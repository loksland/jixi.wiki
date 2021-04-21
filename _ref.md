
### Frame Loop 

```js
pauseTick(){
  ticker.remove(this.tick, this);
}

resumeTick(){
  this.pauseTick();
  ticker.add(this.tick, this);
}

tick(dt){
  
}

```

### Emitters 

Scope can be added with 3rd arg:
```js
player.off('statechange', this.onPlayerStateChange, this)    

if (enabled){
  player.on('statechange', this.onPlayerStateChange, this)    
}
```

### Set Scale 

```js
const s = perc*this.art.vol_slider_bg.scale.x;
this.art.vol_slider_fill.scale.set(s, s);
```

Tweening scale:
```js
gsap.from(this.beginBtn, 0.4, {alpha:0.0, pixi: {scale:this.beginBtn.scale.x*0.7},ease:Power2.easeOut});
```

### Point manipulation 

``` js
let targetPos = card.position.clone();
_card.position.copyFrom(targetPos);
```
### Double click 

``` js
const _lastBgPointerUpTime = this.bgPointerUpTime ? this.bgPointerUpTime : 0;
this.bgPointerUpTime = new Date().getTime();
if (_lastBgPointerUpTime !== 0 && this.bgPointerUpTime-_lastBgPointerUpTime <= DBL_TAP_MS){
  this.bgPointerUpTime = 0;
  this.hide(!this.hidden);
}
```

### Set text color 

```js
this.title.style.fill = 0xff3300
```

### Tracking mouse position 

```js 

this.bgScreen.on('pointermove', this.onPointerMove, this)

onPointerMove(ev){

  let dragPos = ev.data.getLocalPosition(this.parent);
  console.log(dragPos.x, dragPos.y);

}
```
