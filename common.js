const $=id=>document.getElementById(id);
const demo=[{id:'demo',title:'Пример проекта',type:'Фильм',year:'2026',description:'Демонстрационная карточка. Добавьте свой проект через панель студии.',poster:'',video:'',trailer:'',original:'',download:''}];
const configured=!!(SUPABASE_URL&&SUPABASE_KEY);
function local(){try{return JSON.parse(localStorage.getItem('revoice_catalog'))??demo}catch{return demo}}
function saveLocal(v){localStorage.setItem('revoice_catalog',JSON.stringify(v))}
async function api(path,opts={},token=''){const r=await fetch(SUPABASE_URL.replace(/\/$/,'')+path,{...opts,headers:{apikey:SUPABASE_KEY,'Content-Type':'application/json',...(token?{Authorization:'Bearer '+token}:{}),...opts.headers}});if(!r.ok)throw Error(await r.text());const t=await r.text();return t?JSON.parse(t):null}
async function catalog(){return configured?await api('/rest/v1/projects?select=*&order=created_at.desc'):local()}
function safeUrl(s){try{let u=new URL(s);return ['https:','http:'].includes(u.protocol)?u.href:''}catch{return ''}}
function el(tag,txt,cls){let e=document.createElement(tag);if(txt!=null)e.textContent=txt;if(cls)e.className=cls;return e}
function theme(){if(localStorage.getItem('revoice_theme')==='light')document.body.classList.add('light');$('theme')?.addEventListener('click',()=>{document.body.classList.toggle('light');localStorage.setItem('revoice_theme',document.body.classList.contains('light')?'light':'dark')})}theme();
