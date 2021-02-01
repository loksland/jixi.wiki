

# Global Methods &amp; Properties

### game : *Object*
Access to the central *game* module.

### stageW, stageH : *Integer*
The dimensions of the stage, in CSS units.

### config : *Object*

Config data loaded from `bespoke/config.js`

### PixiJS convenience aliases 

`Sprite` PIXI.Sprite  
`Point` PIXI.Point  
`Rectangle` PIXI.Rectangle  
`Text` PIXI.Text  
`Graphics` PIXI.Graphics  
`Container` PIXI.Container  
`loader` PIXI.Loader.shared  
`resources` loader.resources  
`ticker` PIXI.Ticker.shared  

### wait(this, delay, callback, arguments) 

Convenience reference for `TweenMax.delayedCall`

Arguments:
- `this` (Object, optional) Optional object to use as `this` when applying the callback. Use `delay` as the first argument to omit this property.
- `delay` (Number) The wait time in seconds.
- `callback` (Function) The function to call after the delay.
- `arguments` (Array, optional) Arguments to be applied to the callback.

### killWaitsFor(callback)

Cancels queued wait call for given callback function.

Arguments:
- `callback` (function) The function of the queued delay call.

### keyCodes : *Object*

Contains codes for common keyboard keys.

- `keyCodes.ESCAPE`
- `keyCodes.LEFT`
- `keyCodes.RIGHT`
- `keyCodes.UP`
- `keyCodes.DOWN`
- `keyCodes.SPACE`
- `keyCodes.CMD`
- `keyCodes.CNTRL`



