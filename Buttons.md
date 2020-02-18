# Buttons


### Photoshop setup 

Create a layer group with `.btn` prefix, eg. `btn_2.btn(ui,hug:tr)`.
- The first text field found within will be used for `tfParams`. The button style may overwrite some of these properties.
- The alignment of the text field will define how the button will resize horizontally around it's text dimensions.
- The dimensions of the button will be used for the graphic background of the button. The button style will define the other properties.

### Styling buttons 

Edit and add button styles in `bespoke/config.js` > `btnStyles`.
- The `default` button style will be used by default and must exist in the config.
- Set a PSD property called `btnStyle` to use a custom style.

The `btnStyle` can also be defined in the scene before adding art:

```js
// Scene 

constructor(sceneData){
  
  super(...); 
  
  // Map textures to any dynamic content
  this.mapTxInfo({
    'my_btn.btnStyle' : 'feature' // Custom button style
  });
  
}

```

### Down state tint

All buttons will have a tint applied to them during down state.
This is defined in `bespoke/config.js` > `ui.btnTintOn`. 

### Click events 
Buttons added directly to the scene with `addArt()` will fire the scene's `onBtn` method automatically.  
Overwrite this scene method to handle click events:
```js
// Scene

onBtn(btn){ // Overwrite scene method

  if (btn.name == 'my_btn'){
    // Perform action
  }
  
}
```

### Making a button from any display object
Any sprite or container can be converted to a button by using the global `makeBtn` method.

```js 
// Scene

didLoad(ev){
  
  ...

  this.art.my_sprite.makeBtn(this.onMyBtn.bind(this));
  
  ...
  
}

onMyBtn(btn){ 

  // Perform action
  
}

```






