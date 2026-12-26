/* Sample homes used by index.html and app.html.
   s  = score out of 100 for each point
   sc = scores that change if you take a job in Baneshwor
   facts: v = verified, e = estimated, u = unknown */
const HOMES=[
 {id:'patan',name:'Room 2',area:'Patan',photos:['images/patan_1.jpg','images/patan_2.jpg'],owner:'Jikmis Patan',kind:'Jikmis branch',rent:22000,min:15,fare:1200,x:222,y:212,avail:'Free from 1 Jan',
  s:{budget:72,commute:100,transport:90,gym:95,shops:78},sc:{commute:86},
  pro:['~15 min to college','Bus stop 200 m','Gym 300 m'],con:['NPR 4,000 over target rent'],unk:['Parking'],
  facts:[['Rent','NPR 22,000 / mo','v'],['Wi-Fi','100 Mbps fibre','v'],['Water','24 h tank','v'],['Furnished','Yes','v'],['Travel to college','~15 min by bus','e'],['Nearest gym','300 m','e'],['Bus stop','200 m','e'],['Parking','Not provided','u']]},
 {id:'jham',name:'Studio',area:'Jhamsikhel',photos:['images/patan_2.jpg','images/thamel_2.jpg'],owner:'Landlord · S. Maharjan',kind:'Independent',rent:20500,min:20,fare:1500,x:186,y:222,avail:'Free from 1 Jan',
  s:{budget:85,commute:85,transport:80,gym:60,shops:85},sc:{commute:78},
  pro:['~20 min to college','Cafés & shops nearby'],con:['Gym 600 m'],unk:['Parking','Water hours'],
  facts:[['Rent','NPR 20,500 / mo','v'],['Wi-Fi','60 Mbps','v'],['Water','Unknown hours','u'],['Furnished','Partly','v'],['Travel to college','~20 min by bus','e'],['Nearest gym','600 m','e'],['Parking','Unknown','u']]},
 {id:'thamel',name:'Room 4',area:'Thamel',photos:['images/thamel_1.jpg','images/thamel_2.jpg','images/thamel_3.jpg'],owner:'Jikmis Thamel',kind:'Jikmis branch',rent:17000,min:35,fare:2200,x:178,y:118,avail:'Free now',
  s:{budget:100,commute:40,transport:62,gym:98,shops:95},sc:{commute:52},
  pro:['Low rent','Gym 150 m','Market on doorstep'],con:['~35 min to college'],unk:[],
  facts:[['Rent','NPR 17,000 / mo','v'],['Wi-Fi','100 Mbps','v'],['Water','24 h','v'],['Furnished','Yes','v'],['Travel to college','~35 min by bus','e'],['Nearest gym','150 m','e'],['Parking','Bike only','v']]},
 {id:'boudha',name:'Apartment A',area:'Boudha',photos:['images/boudha_1.jpg','images/boudha_2.jpg','images/boudha_3.jpg'],owner:'Jikmis Boudha',kind:'Jikmis branch',rent:18000,min:55,fare:3500,x:306,y:108,avail:'Free from 15 Jan',
  s:{budget:100,commute:15,transport:77,gym:80,shops:90},sc:{commute:0,transport:38},
  pro:['Lowest rent','Gym & market nearby'],con:['~55 min each way to college'],unk:[],
  facts:[['Rent','NPR 18,000 / mo','v'],['Wi-Fi','100 Mbps','v'],['Water','24 h','v'],['Furnished','Yes','v'],['Travel to college','~55 min by bus','e'],['Nearest gym','400 m','e'],['Parking','Yes','v']]},
 {id:'kirtipur',name:'2-bed flat',area:'Kirtipur',photos:['images/boudha_3.jpg','images/terrace.jpg'],owner:'Landlord A',kind:'Independent',rent:15000,min:40,fare:2400,x:104,y:226,avail:'Free now',pending:true,
  s:{budget:100,commute:45,transport:50,gym:20,shops:60},sc:{commute:40},
  pro:['Cheapest option','Quiet area'],con:['~40 min to college','No gym within 1 km'],unk:['Wi-Fi speed','Water hours'],
  facts:[['Rent','NPR 15,000 / mo','e'],['Wi-Fi','Unknown','u'],['Water','Unknown','u'],['Furnished','No','e'],['Travel to college','~40 min by bus','e'],['Nearest gym','1.4 km','e']]}
];

/* The five points every home is scored on: key, label, how sure we are */
const POINTS=[['budget','Budget fit','v'],['commute','Commute time','e'],['transport','Public transport','e'],['gym','Gym nearby','e'],['shops','Shops & market','e']];

/* How much each point matters before the person moves a slider (0 to 5) */
const START_WEIGHTS={budget:4,commute:5,transport:3,gym:2,shops:1};

/* Match % = total of (weight x score) / total of weights */
function matchScore(scores,weights){
 let sum=0,total=0;
 for(const [key] of POINTS){
  sum+=weights[key]*scores[key];
  total+=weights[key];
 }
 return total?Math.round(sum/total):0;
}

/* 22000 becomes "NPR 22,000" */
function npr(amount){return 'NPR '+Math.round(amount).toLocaleString('en-IN')}
