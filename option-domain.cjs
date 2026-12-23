'use strict';
function resolveOptions(product,selections,ingredients){
 const fail=m=>{throw Error(m)},valid=n=>typeof n==='number'&&Number.isFinite(n)&&n>=0;
 if(!valid(product.price)||!Array.isArray(product.groups)||!Array.isArray(selections))fail('Invalid product');
 const groups=new Map(),ids=new Set(),catalog=new Map(ingredients.map(x=>[x.sku,x])),picked=new Map(),components=new Map(),snapshot=[];
 for(const g of product.groups){if(!g.id||groups.has(g.id)||!Array.isArray(g.choices))fail('Invalid group');groups.set(g.id,g);for(const c of g.choices){if(!c.id||ids.has(c.id))fail('Duplicate choice');ids.add(c.id)}}
 for(const s of selections){if(picked.has(s.groupId)||!groups.has(s.groupId))fail('Invalid selection');picked.set(s.groupId,s.choiceId)}
 function add(c){const ing=catalog.get(c.sku);if(!ing||ing.active===false||ing.unit!==c.unit||!valid(c.quantity)||c.quantity===0)fail('Invalid ingredient: '+c.sku);const key=c.sku+'|'+c.unit;components.set(key,{sku:c.sku,unit:c.unit,quantity:(components.get(key)?.quantity||0)+c.quantity})}
 let price=product.price;for(const c of product.baseComponents||[])add(c);
 for(const g of groups.values()){if(!picked.has(g.id)){if(g.required)fail('Required group');continue}const c=g.choices.find(x=>x.id===picked.get(g.id));if(!c||c.active===false||!valid(c.surcharge)||!Array.isArray(c.components))fail('Invalid choice');price+=c.surcharge;for(const x of c.components)add(x);snapshot.push({groupId:g.id,choiceId:c.id,label:c.label,surcharge:c.surcharge,components:c.components.map(x=>({...x}))})}
 return {price:Math.round(price*100)/100,components:[...components.values()],snapshot,revision:product.revision};
}
module.exports={resolveOptions};
