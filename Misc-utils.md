# Utils 

### jx.utils.angleDegsBetweenPoints(ptA, ptB) : *Number*

Returns the angle from ptA to ptB, in degrees. Set up art facing to the right to plug the resulting value straight into the sprite's `angle` property.

```  
     -90°/270°
       .-.
 ±180°(   ) 0°/360°
       '-'
       90°
```

Arguments:
- `ptA` (PIXI.Point) The origin position
- `ptB` (PIXI.Point) The target position 

Returns:
- (Number) The angle in degrees

### jx.utils.projectFromPointDeg(pt, angleDegs, dist) : *Number*

Projects from given origin at angle and distance and returns the resultant position.

```  
     -90°/270°
       .-.
 ±180°(   ) 0°/360°
       '-'
       90°
```

Arguments:
- `pt` (PIXI.Point) The origin position
- `angleDegs` (Number) The angle in degrees
- `dist` (Number) The distance to project

Returns:
- (PIXI.Point) The resulting position


### jx.wait(this, delay, callback, arguments) 

Convenience reference for `TweenMax.delayedCall`

Arguments:
- `this` (Object, optional) Optional object to use as `this` when applying the callback. Use `delay` as the first argument to omit this property.
- `delay` (Number) The wait time in seconds.
- `callback` (Function) The function to call after the delay.
- `arguments` (Array, optional) Arguments to be applied to the callback.

### jx.killWaitsFor(callback)

Cancels queued wait call for given callback function.

Arguments:
- `callback` (function) The function of the queued delay call.
