'use strict';
// Isolated reference implementation, not wired to production.
// Integer base units and micro-AUD per unit.
const clone=x=>JSON.parse(JSON.stringify(x));
function allocate(lots,demands,date){
 const copy=clone(lots),allocations=[];
 for(const d of demands){
 if(!Number.isSafeInteger(d.qty)||d.qty<=0)throw Error('Invalid quantity');
 let left=d.qty;
 for(const l of copy.filter(l=>l.sku===d.sku&&l.date<=date).sort((a,b)=>a.date.localeCompare(b.date)||String(a.id).localeCompare(String(b.id)))){
 const qty=Math.min(left,l.remaining);if(qty<=0)continue;
 l.remaining-=qty;left-=qty;allocations.push({lot:l.id,sku:d.sku,qty});if(!left)break;
 }
 if(left)throw Error('Insufficient stock: '+d.sku);
 }
 return {lots:copy,allocations};
}
function cost(allocations,lots){
 let known=0,missing=0;
 for(const a of allocations){const l=lots.find(l=>l.id===a.lot);if(!l||l.unitCost==null)missing+=a.qty;else known+=a.qty*l.unitCost;}
 return {known,missing,total:missing?null:known};
}
function complete(state,order){
 if(state.orders[order.id]){if(JSON.stringify(state.orders[order.id].demands)!==JSON.stringify(order.demands))throw Error('Conflicting retry');return state;}
 const result=allocate(state.lots,order.demands,order.date);
 return {...state,lots:result.lots,orders:{...state.orders,[order.id]:{...order,allocations:result.allocations}}};
}
function cancel(state,id){
 const o=state.orders[id];if(!o)return state;
 const next=clone(state);
 for(const a of o.allocations)next.lots.find(l=>l.id===a.lot).remaining+=a.qty;
 delete next.orders[id];return next;
}
module.exports={allocate,cost,complete,cancel};
