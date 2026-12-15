(()=>{
 if(location.origin==='https://hejianmao.github.io'&&location.pathname.startsWith('/AutoNext-iOS/'))return alert('书签运行正常 · v3。请在 Telegram Web A 中再次点此书签。');
 if(location.origin!=='https://web.telegram.org'||!location.pathname.startsWith('/a/'))return alert('请在 Telegram Web A 中使用');
 if(window.__anStop&&window.__anStop.version!==3)window.__anStop();
 if(window.__anStop){window.__anStop();return alert('已退出连播，再点书签可重新开启')}
 const d=document,active=()=>d.querySelector('.MediaViewerSlide--active,[data-testid="media-viewer-current"]')||d.querySelector('video#media-viewer-video')?.parentElement,b=d.createElement('button');
 b.style.cssText='position:fixed;top:calc(65px + env(safe-area-inset-top));right:12px;z-index:2147483647;background:#132b32ee;color:#8af8cc;border:1px solid #5caa99;border-radius:22px;padding:10px;font:14px system-ui';
 b.type="button";
 let auto=true,v,loop,start,dir=1,until=0,timer,last='',skip=0,busy=false;
 function label(msg){clearTimeout(timer);b.textContent=msg||b.dataset.mode||(auto?'连播 · 开':'连播 · 关');if(msg)timer=setTimeout(()=>label(),1600)}
 b.onclick=e=>{e.stopPropagation();auto=!auto;skip=0;label();if(v)v.loop=auto?false:loop};
 function move(n,chain=false){
  const a=active();if(!a||busy||d.hidden||d.fullscreenElement)return;
  if(!chain)skip=0;
  dir=n;busy=true;label(n>0?'下一条 ↑':'上一条 ↓');
  let key=n>0?'ArrowRight':'ArrowLeft';
  a.dispatchEvent(new KeyboardEvent('keydown',{key,code:key,bubbles:true,cancelable:true}));
  until=Date.now()+500;
 }
 function end(e){if(auto&&e.target===v&&active()?.contains(v)&&!v.webkitDisplayingFullscreen)move(1)}
 function touch(e){
  const area=active()?.closest('.MediaViewerSlides')||active();
  if(!area?.contains(e.target)||e.target.closest('button,input,a,.VideoPlayerControls')||e.touches.length!==1){start=null;return}
  start=e.touches[0];e.stopImmediatePropagation()
 }
 function drag(e){if(start){e.stopImmediatePropagation();if(e.cancelable)e.preventDefault()}}
 function lift(e){
  if(!start)return;
  let t=e.changedTouches[0],y=start.clientY-t.clientY,x=start.clientX-t.clientX;
  start=null;e.stopImmediatePropagation();
  if(Math.max(Math.abs(y),Math.abs(x))>46){e.preventDefault();move((Math.abs(y)>Math.abs(x)?y:x)>0?1:-1)}
 }
 function reset(){start=null}
 const events={touchstart:touch,touchmove:drag,touchend:lift,touchcancel:reset,ended:end};
 for(let k in events)window.addEventListener(k,events[k],{capture:true,passive:false});
 function restore(){if(v)v.loop=loop;v=null}
 function tick(){
  const a=active(),host=a?.closest('dialog[open]')||d.documentElement;
  if(b.parentNode!==host)host.append(b);
  b.hidden=false;
  const mode=!a?'连播就绪 · 请点开视频':!a.querySelector('video')?'已开启 · 等待视频':'';
  if(b.dataset.mode!==mode){b.dataset.mode=mode;label()}
  if(!a){restore();busy=false;skip=0;last='';return}
  if(busy&&Date.now()<until)return;
  const changed=busy;busy=false;
  const video=a.querySelector('video'),img=a.querySelector('img'),id=video?(video.currentSrc||video.src):img?.src;
  if(video){
   if(video!==v||id!==last){
    if(video!==v){restore();v=video;loop=v.loop}
    skip=0;last=id;
    if(auto)v.loop=false;
    if(v.paused&&!v.ended)v.play().catch(()=>{if(v===video&&v.paused)label('轻点视频播放')});
   }else if(changed)label('已到边界或未切换');
   if(auto&&v.loop)v.loop=false
  }else if(changed&&img&&id&&id!==last&&!a.querySelector('.VideoPlayer')&&skip<15){
   restore();last=id;skip++;move(dir,true)
  }else if(changed)label('请手动滑动')
 }
 label();tick();const poll=setInterval(tick,180);
 window.__anStop=()=>{clearInterval(poll);clearTimeout(timer);restore();b.remove();for(let k in events)window.removeEventListener(k,events[k],true);delete window.__anStop};
 window.__anStop.version=3
})()
