(() => {
 'use strict';
 const pages=window.DOC_PAGES, $=id=>document.getElementById(id);
 const repo='https://github.com/h4chub/WindUI', branch='review/huss-theme';
 const raw='https://raw.githubusercontent.com/h4chub/WindUI/'+branch+'/';
 const esc=s=>String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
 const slug=s=>s.toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'');
 let version='1.0.0',previousFocus,results=[],selected=0;
 const download=()=>raw+(version==='latest'?'dist/main.lua':'versions/'+version+'.lua');
 const highlight=source=>source.split(/(--[^\n]*|"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'|\b(?:local|function|end|return|true|false|nil)\b)/g).map(t=>t.startsWith('--')?'<span class="token-comment">'+esc(t)+'</span>':/^['"]/.test(t)?'<span class="token-string">'+esc(t)+'</span>':/^(local|function|end|return|true|false|nil)$/.test(t)?'<span class="token-keyword">'+t+'</span>':esc(t)).join('');
 function current(){return pages.find(p=>p.id===location.hash.slice(1).split('/')[0])||pages[0];}
 const groups=[...new Set(pages.map(p=>p.group))];
 $('navigation').innerHTML=groups.map(g=>'<div class="nav-group"><div class="nav-group-title">'+esc(g)+'</div>'+pages.filter(p=>p.group===g).map(p=>'<a href="#'+p.id+'" data-page="'+p.id+'">'+esc(p.id==='introduction'?'Introduction':p.title)+(p.id==='banner'?'<span class="new">HUSS</span>':'')+'</a>').join('')+'</div>').join('');
 function render(scroll=true){
  const p=current(),index=pages.indexOf(p);document.title=(p.id==='introduction'?'Documentation':p.title)+' · Huss WindUI';
  $('navigation').querySelectorAll('a').forEach(a=>{const active=a.dataset.page===p.id;a.classList.toggle('active',active);if(active)a.setAttribute('aria-current','page');else a.removeAttribute('aria-current');});
  const blocks=p.sections.map((s,i)=>'<section id="section-'+i+'"><h2>'+esc(s.title)+'</h2>'+(s.text?'<p>'+esc(s.text)+'</p>':'')+(s.code?'<div class="code-block"><div class="code-toolbar"><span>'+(s.code.startsWith('git clone')?'Terminal':'Luau')+'</span><button class="copy" data-code="'+i+'" aria-label="Copy '+esc(s.title)+' code">Copy</button></div><pre><code>'+highlight(s.code.replaceAll('{{URL}}',download()))+'</code></pre></div>':'')+(s.rows?'<div class="table-scroll"><table><thead><tr>'+s.rows[0].map((_,i)=>'<th>'+(i===0?'Option':i===1?'Details':'Reference')+'</th>').join('')+'</tr></thead><tbody>'+s.rows.map(r=>'<tr>'+r.map(c=>'<td>'+esc(c)+'</td>').join('')+'</tr>').join('')+'</tbody></table></div>':'')+(s.note?'<div class="note"><b>Before you build</b>'+esc(s.note)+'</div>':'')+'</section>').join('');

  $('content').innerHTML='<div class="breadcrumb"><span>Docs</span><span>/</span><span>'+esc(p.group)+'</span></div><h1>'+esc(p.title)+'</h1><p class="lead">'+esc(p.lead)+'</p>'+blocks+'<a class="edit-link" target="_blank" rel="noopener noreferrer" href="'+repo+'/tree/'+branch+'/src">Explore the source on GitHub ↗</a><div class="page-footer">'+(pages[index-1]?'<a href="#'+pages[index-1].id+'"><small>Previous</small>← '+esc(pages[index-1].title)+'</a>':'<span></span>')+(pages[index+1]?'<a href="#'+pages[index+1].id+'"><small>Next</small>'+esc(pages[index+1].title)+' →</a>':'<a href="https://github.com/Footagesus/WindUI" target="_blank" rel="noopener noreferrer"><small>Upstream</small>Original WindUI ↗</a>')+'</div>';
  $('outline').innerHTML='<strong>On this page</strong>'+p.sections.map((s,i)=>'<a href="#'+p.id+'/section-'+i+'">'+esc(s.title)+'</a>').join('')+'<a href="https://footagesus.github.io/WindUI-Docs/" target="_blank" rel="noopener noreferrer">Upstream documentation ↗</a>';
  document.body.classList.remove('nav-open');$('menu').setAttribute('aria-expanded','false');
  if(scroll){const target=location.hash.split('/')[1];if(target&&/^section-\d+$/.test(target))document.getElementById(target)?.scrollIntoView();else window.scrollTo(0,0);}
 }
 $('content').addEventListener('click',async e=>{const b=e.target.closest('button.copy');if(!b)return;const code=current().sections[Number(b.dataset.code)].code.replaceAll('{{URL}}',download());try{await navigator.clipboard.writeText(code);b.textContent='Copied';$('announcement').textContent='Code copied to clipboard';}catch{b.textContent='Select code';const range=document.createRange();range.selectNodeContents(b.closest('.code-block').querySelector('code'));const selection=window.getSelection();selection.removeAllRanges();selection.addRange(range);$('announcement').textContent='Clipboard unavailable. Code selected for manual copying.';}});
 $('version').addEventListener('change',()=>{version=$('version').value;render(false);$('announcement').textContent='Examples now use '+version;});
 $('menu').addEventListener('click',()=>{$('menu').setAttribute('aria-expanded',String(document.body.classList.toggle('nav-open')));});
 document.addEventListener('keydown',e=>{if(e.key==='Escape'&&document.body.classList.contains('nav-open')){document.body.classList.remove('nav-open');$('menu').setAttribute('aria-expanded','false');$('menu').focus();}});
 $('theme').addEventListener('click',()=>{const light=document.documentElement.dataset.theme!=='light';document.documentElement.dataset.theme=light?'light':'dark';$('theme').setAttribute('aria-label','Switch to '+(light?'dark':'light')+' theme');});
 function showResults(){const q=$('search-input').value.trim().toLowerCase();const words=q.split(/\s+/).filter(Boolean);results=pages.filter(p=>words.every(w=>(p.title+' '+p.group+' '+p.lead+' '+p.sections.map(s=>s.title+' '+s.text+' '+(s.code||'')).join(' ')).toLowerCase().includes(w))).slice(0,12);selected=0;paintResults();}
 function paintResults(){$('search-results').innerHTML=results.length?results.map((p,i)=>'<button role="option" id="result-'+i+'" class="result" data-result="'+i+'" aria-selected="'+(selected===i)+'">'+esc(p.title)+'<span>'+esc(p.group)+'</span></button>').join(''):'<div class="empty">No matching pages. Try “banner” or “slider”.</div>';if(results.length)$('search-input').setAttribute('aria-activedescendant','result-'+selected);else $('search-input').removeAttribute('aria-activedescendant');}
 function openSearch(){if($('search-dialog').open)return;previousFocus=document.activeElement;$('search-input').value='';showResults();$('search-dialog').showModal();$('search-input').focus();}
 function choose(i){const p=results[i];if(!p)return;$('search-dialog').close();location.hash=p.id;render();$('content').focus({preventScroll:true});}
 $('search-open').addEventListener('click',openSearch);$('search-close').addEventListener('click',()=>$('search-dialog').close());$('search-dialog').addEventListener('close',()=>previousFocus?.focus());$('search-input').addEventListener('input',showResults);
 $('search-results').addEventListener('click',e=>{const b=e.target.closest('[data-result]');if(b)choose(Number(b.dataset.result));});
 $('search-input').addEventListener('keydown',e=>{if(e.key==='Escape'){e.preventDefault();$('search-dialog').close();return;}if(e.key==='ArrowDown'||e.key==='ArrowUp'){e.preventDefault();if(!results.length)return;selected=(selected+(e.key==='ArrowDown'?1:-1)+results.length)%results.length;paintResults();$('result-'+selected)?.scrollIntoView({block:'nearest'});}if(e.key==='Enter'){e.preventDefault();choose(selected);}});
 document.addEventListener('keydown',e=>{if((e.metaKey||e.ctrlKey)&&e.key.toLowerCase()==='k'){e.preventDefault();openSearch();}});
 window.addEventListener('hashchange',()=>render());render(false);
})();
