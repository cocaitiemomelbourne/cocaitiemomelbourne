'use strict';
const {complete,cancel,cost}=require('../v4-fifo-reference.cjs');
const base={lots:[{id:'a',sku:'X',date:'2026-01-01',remaining:10,unitCost:2000000},{id:'b',sku:'X',date:'2026-01-02',remaining:10,unitCost:3000000}],orders:{}};
const o={id:'1',date:'2026-01-03',demands:[{sku:'X',qty:12}]};
const sold=complete(base,o);
const check=(name,ok)=>{if(!ok)throw Error(name);console.log('PASS '+name)};
check('FIFO 12 units',cost(sold.orders['1'].allocations,sold.lots).total===26000000);
check('stock 8',sold.lots.reduce((s,l)=>s+l.remaining,0)===8);
check('retry',complete(sold,o)===sold);
check('cancel',JSON.stringify(cancel(sold,'1'))===JSON.stringify(base));
const edited=complete(cancel(sold,'1'),{...o,demands:[{sku:'X',qty:8}]});
check('edit 8',cost(edited.orders['1'].allocations,edited.lots).total===16000000);
check('reprice',cost(sold.orders['1'].allocations,sold.lots.map(l=>l.id==='a'?{...l,unitCost:2500000}:l)).total===31000000);
check('missing cost',cost(sold.orders['1'].allocations,sold.lots.map(l=>({...l,unitCost:null}))).total===null);
let rejected=false;try{complete(base,{...o,demands:[{sku:'X',qty:21}]})}catch{rejected=true}
check('reject shortage without mutation',rejected&&base.lots[0].remaining===10&&base.lots[1].remaining===10);
