# ui

Projection and scale aware convenience extensions of Pixi display object classes. Relies on exported PSD data.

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
