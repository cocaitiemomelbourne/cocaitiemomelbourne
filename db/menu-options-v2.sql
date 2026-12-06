create or replace function public.cct_menu_save_options_v2(
 p_passcode text, p_product_id bigint, p_expected_updated_at timestamptz,
 p_request_id uuid, p_data jsonb
) returns jsonb language plpgsql security definer set search_path=pg_catalog as $$
declare saved jsonb; vi jsonb:=p_data->'option_groups'; en jsonb:=p_data->'option_groups_en';
 old_vi jsonb; old_en jsonb; g jsonb; translation jsonb; i integer;
begin
 if public.cct_menu_authorize_v1(p_passcode) is not true then raise exception 'not_authorized'; end if;
 perform pg_advisory_xact_lock(hashtext('cct-menu-request-'||p_request_id::text));
 if exists(select 1 from public.cct_menu_requests where request_id=p_request_id) then
   return public.cct_menu_save_v1(p_passcode,p_product_id,p_expected_updated_at,p_request_id,p_data);
 end if;
 if jsonb_typeof(vi) is distinct from 'array' or jsonb_typeof(en) is distinct from 'array'
 or jsonb_array_length(vi)<>jsonb_array_length(en) or jsonb_array_length(vi)>20 then
   raise exception 'invalid_option_groups';
 end if;
 select option_groups,option_groups_en into old_vi,old_en from public.products where id=p_product_id for update;
 -- These menus have positional or text-based pricing/recipe rules.
 if p_product_id in (1,40,140,142) and jsonb_array_length(vi)<>jsonb_array_length(old_vi) then
   raise exception 'linked_option_group_count';
 end if;
 for i in 0..jsonb_array_length(vi)-1 loop
   g:=vi->i; translation:=en->i;
   if coalesce(length(btrim(g->>'name')),0) not between 1 and 160
   or coalesce(length(btrim(translation->>'name')),0) not between 1 and 160
   or jsonb_typeof(g->'required') is distinct from 'boolean'
   or translation->'required' is distinct from g->'required'
   or jsonb_typeof(g->'choices') is distinct from 'array'
   or jsonb_typeof(translation->'choices') is distinct from 'array' then
     raise exception 'invalid_option_groups';
   end if;
   if jsonb_array_length(g->'choices') not between 1 and 30
   or jsonb_array_length(g->'choices')<>jsonb_array_length(translation->'choices')
   or exists(select 1 from jsonb_array_elements((g->'choices')||(translation->'choices')) x
             where jsonb_typeof(x)<>'string' or length(btrim(x#>>'{}')) not between 1 and 160)
   then raise exception 'invalid_option_choices'; end if;
   if exists(select 1 from jsonb_array_elements(jsonb_build_array(g,translation)) grp
      where grp ? 'display_labels' and case
        when jsonb_typeof(grp->'display_labels') is distinct from 'array' then true
        else jsonb_array_length(grp->'display_labels')<>jsonb_array_length(grp->'choices')
          or exists(select 1 from jsonb_array_elements(grp->'display_labels') label
                    where jsonb_typeof(label)<>'string' or length(btrim(label#>>'{}')) not between 1 and 160)
      end) then raise exception 'invalid_option_labels'; end if;
   if (p_product_id in (140,142) or (p_product_id=40 and i>=3))
     and ((g-'display_labels') is distinct from (old_vi->i)-'display_labels' or (translation-'display_labels') is distinct from (old_en->i)-'display_labels') then
     raise exception 'linked_option_pricing';
   end if;
   if p_product_id in (1,40,140,142) and
      (g->'name' is distinct from old_vi->i->'name' or translation->'name' is distinct from old_en->i->'name'
       or g->'required' is distinct from old_vi->i->'required'
       or ((p_product_id<>40 or i<>0) and g->'choices'->0 is distinct from old_vi->i->'choices'->0)
       or exists(select 1 from jsonb_array_elements(g->'choices') with ordinality v(choice,n)
               join jsonb_array_elements(translation->'choices') with ordinality e(choice,n) using(n)
               where not exists(select 1 from jsonb_array_elements(old_vi->i->'choices') with ordinality ov(choice,n)
               join jsonb_array_elements(old_en->i->'choices') with ordinality oe(choice,n) using(n)
               where v.choice=ov.choice and e.choice=oe.choice)
               and not (p_product_id=40 and i<3 and v.choice=e.choice and exists(
                 select 1 from public.cct_ingredient_catalog c
                 where c.sku like 'NL-SUA-%' and c.unit='g' and c.name=v.choice#>>'{}'
               )))) then
      raise exception 'linked_option_choices';
   end if;
 end loop;
 saved:=public.cct_menu_save_v1(p_passcode,p_product_id,p_expected_updated_at,p_request_id,p_data);
 update public.products set option_groups=vi,option_groups_en=en
 where id=(saved->>'id')::bigint returning to_jsonb(products) into saved;
 update public.products_draft set option_groups=vi,option_groups_en=en where id=(saved->>'id')::bigint;
 return saved;
end $$;
revoke all on function public.cct_menu_save_options_v2(text,bigint,timestamptz,uuid,jsonb) from public;
grant execute on function public.cct_menu_save_options_v2(text,bigint,timestamptz,uuid,jsonb) to anon,authenticated;

create or replace function public.cct_menu_jellyfish_catalog_v1(p_passcode text)
returns jsonb language plpgsql stable security definer set search_path=pg_catalog as $$
begin
 if public.cct_menu_authorize_v1(p_passcode) is not true then
   raise exception 'not_authorized';
 end if;
 return (select coalesce(jsonb_agg(jsonb_build_object('sku',sku,'name',name) order by name,sku),'[]')
         from public.cct_ingredient_catalog where sku like 'NL-SUA-%' and unit='g');
end $$;
revoke all on function public.cct_menu_jellyfish_catalog_v1(text) from public;
grant execute on function public.cct_menu_jellyfish_catalog_v1(text) to anon,authenticated;
