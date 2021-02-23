# scaler

Handles scaling, screen density, resize events and layout.

There are two units used to measure distance information:
- `pixels` are the physical pixels on screen. 
  This unit will be double for a 2x retina screen.
- `points` are screen density independent units, that match CSS units.

**Artboards** represent the PSD (art) document dimensions. 
When a layout is translated from Photoshop to the screen, positions are calculated based on **artboard projections**, set via `configureArtboard()` method.

## Methods  

### configureArtboard(artboardDims, artboardScaleFactor, artboardProjectionParams)
Configures how layouts will be translated to the screen.
- *artboardDims* (object) defines the width and height of all PSD docs, in pts. Eg. `{width:,height}`
- *artboardScaleFactor* (float) The density of the artboard.  
  eg. If the PSD is x2 retina, then this will be set to 2.0
- *artboardProjectionParams* (object) used to create the artboard projections.  
  `default` and `ui` should be present.
  - *alignment* (object,{x:%int%,y:%int%}) -1 (left/top) 0:(centered) 1:(right/bottom) 
  - *scaleToFit* (string) `w` / `h` / `contain` / `cover` (case insensitive). 
  - *minDensity* (float) limits up scaling. Eg. 1.0 will scale no larger than SD on retina. 
  - *matchProjScale* (string) projection slug to match the scale of other projection before applying own limits 
  - *pinToProj* (string) projection slug to be used for positioning
  - *minScale* (float) minimum scale. `1.0` will match PSD.
  - *maxScale* (float) maximum scale. 
  
Example:

```js
const artboardDims = {width: Math.round(756.0*0.5), height:Math.round(1334.0*0.5)}; 
const artboardScaleFactor = 2.0; // How many px in a pt in art
const artboardProjectionParams = {
  default: {
    alignment: {x:0, y:0}, // -1 (left/top) 0:(centered) 1:(right/bottom) 
    scaleToFit: 'contain', // `w` / `h` / `contain` / 'cover' (case insensitive). 
    minDensity: 1.0 // Limits up scaling. Eg. 1.0 will scale no larger than SD on retina. 
  },
  ui: {
    matchProjScale: 'default', // Match the scale of other projection before applying own limits 
    pinToProj: 'default', // Other projection will be used to position 
    minScale: 1, // Lock scale to no smaller than pts match with art.
    maxScale: 1.2 // Avoid oversized UI elements
  }
};
scaler.configureArtboard(artboardDims, artboardScaleFactor, artboardProjectionParams);
```

## Properties 

### scaleFactor, uiScaleFactor
Float values representing `default` and `ui` projection scale factors.
These properties are used to convert from PSD pts to layout pts.
Eg. 
```js
let tenPt = scaler.scaleFactor * 10.0*0.5; // Convert 10px in a retina PSD to screen points
```





















- - - 



## Methods

### ui.registerPsdInfo(psdData)

Pass the exported PSD JSON data to the `ui` class.

Example:
```js 
ui.registerPsdInfo(utils.requireAll(require.context('./ui', false, /.json$/)))
```

### %display_obj_class%.fromTx(txPath)

Loads supplied texture to target class automatically scaled and positioned based on the projection properties of the `scaler` class.

- *txPath* (string) a reference to the containing PSD document and name, separated by a fwd slash.

*Returns*

- *added* (DisplayObject) Display object instance

Example:
```js
const ico = Sprite.fromTx('home.psd/icon'); 
```

Supported display objects:
- *Sprite* - `layer` in PSD. (`.img` is assumed)
- *Container* - `layer.div` in PSD.
- *Text* - `layer.tf` in PSD. 
- *Btn* - `layer.btn` in PSD. 
- *Graphics* - `layer.rect` in PSD. 

### ui.addArt(txNameGlobArguments)

Will add all matching textures to the calling instance according to nesting, scale and position settings in the PSD export data and `scaler` class.

This method is usually called by a `scene` (or `camera`) and will load textures found in the PSD associated with the scene via the `psdID` property.

Nested display objects (display objects within display objects) are automatically added as well.

- **txNameGlobArguments** (string) optional textures to include / exclude.  
  Accepts wildcard filtering Eg. `*_tx_suffix`, `!tf_match*`, `tx_prefix_*`

Returns:

- *added* (array) An array of display objects added to the calling instance.
- All display objects added will also be appended to a property called `art` of the calling instance, in a lookup object by texture name.

Example: 
```js
didLoad(ev){
  
  super.didLoad(ev)
  
  const added = this.addArt('!healthbar', 'player_*', '!mountains*');
  
  const head = this.art.player_head; // Access added display object
  
  // ...
  
}
```

### registerFonts(fontConfig)

Assign webfonts to be used within the app. 

- *fontConfig* (object) a list of font settings
  - *fontURL* the URL to the Google Font. (Only Google fonts are supported)
  - *psdFontName* the name of the font coming from PSD data
  - *fallbacks* list of CSS fonts to use as backup 

Example:
```js
let fonts = {
  body: {
    fontURL: 'https://fonts.googleapis.com/css?family=Lato&display=swap', 
    psdFontName: 'Lato-Regular',
    fallbacks: ['Georgia', 'Times', 'Times New Roman', 'serif'] // Font family fallbacks
  },
  headingRegular: {
    fontURL: 'https://fonts.googleapis.com/css?family=Gorditas&display=swap', 
    psdFontName: 'Gorditas-Regular',
    fallbacks: ['Georgia', 'Times', 'Times New Roman', 'serif'] // Font family fallbacks
  },
  heading: {
    fontURL: 'https://fonts.googleapis.com/css?family=Gorditas&display=swap', 
    psdFontName: 'Gorditas-Bold',
    fallbacks: ['GillSans', 'Calibri', 'Trebuchet', 'sans-serif'] // Font family fallbacks
  }
}
ui.registerFonts(fonts);
```
