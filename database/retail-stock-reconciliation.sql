-- Read-only inventory diagnosis. The FIFO balance is useful for comparison,
-- but it does not establish the sellable quantity for a discrepant SKU.
create or replace function public.cct_retail_stock_reconciliation_v1(
  p_passcode text,
  p_product_id bigint
) returns jsonb
language plpgsql stable security definer
set search_path = pg_catalog
as $function$
begin
  if public.cct_production_auth_v1(p_passcode) is not true then
    raise exception 'not_authorized';
  end if;

  return (
    with product as (
      select id, stock_qty from public.products where id = p_product_id
    ), lot_balance as (
      select b.id, b.received_on, b.quantity, f.remaining
      from public.cct_cost_batches b
      join cct_internal.waste_retail_balances(p_product_id) f on f.lot_id = b.id
      where b.product_id = p_product_id
        and b.received_on <= (now() at time zone 'Australia/Melbourne')::date
    ), order_lines as (
      select o.order_number, o.status, i.value->>'stock_deducted' as deducted,
             (i.value->>'qty')::numeric as quantity
      from public.order_commits o
      cross join lateral jsonb_array_elements(o.items) i
      where i.value->>'id' = p_product_id::text
        and jsonb_typeof(i.value->'qty') = 'number'
    )
    select jsonb_build_object(
      'menu_stock', product.stock_qty,
      'fifo_balance', (select sum(remaining) from lot_balance),
      'lots', (select coalesce(jsonb_agg(to_jsonb(l) order by l.received_on, l.id), '[]') from lot_balance l),
      'reserved', (select coalesce(sum(quantity), 0) from order_lines
        where status in ('new', 'confirmed', 'ready') and deducted = 'true'),
      'orders', (select coalesce(jsonb_agg(to_jsonb(line) order by order_number desc), '[]')
        from (select * from order_lines order by order_number desc limit 30) line),
      'waste', (select coalesce(jsonb_agg(to_jsonb(event) order by occurred_on desc), '[]')
        from (select occurred_on, quantity, voided_at is not null as voided
          from cct_internal.waste_events
          where kind = 'retail' and source_id = p_product_id
          order by occurred_on desc, id desc limit 30) event)
    )
    from product
  );
end;
$function$;

revoke all on function public.cct_retail_stock_reconciliation_v1(text, bigint) from public;
grant execute on function public.cct_retail_stock_reconciliation_v1(text, bigint) to anon, authenticated;
