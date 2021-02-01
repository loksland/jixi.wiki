# Utils 

### utils.angleDegsBetweenPoints(ptA, ptB) : *Number*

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

### utils.projectFromPointDeg(pt, angleDegs, dist) : *Number*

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