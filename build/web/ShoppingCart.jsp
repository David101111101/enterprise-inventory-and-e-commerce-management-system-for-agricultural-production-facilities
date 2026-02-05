<%-- 
    Document   : ShoppingCart
    Created on : 03-dic-2013, 1:22:44
    Author     : david_000
--%>
<%  
    
    //Saves the Name oF the Sede selected by the user in "indexClient.jsp"
     String NombreSede =request.getParameter("NombreSede1");
    
%>

<%@page import="javax.swing.JOptionPane"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Carro De Compras La Fazenda</title>
        
        <!--script for the getEmployees() method that has been assigned to the onclick event of the html button  -->
<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.3/jquery.min.js"></script>

<style>
/*! normalize.css v2.1.2 | MIT License | git.io/normalize */

/* ==========================================================================
   HTML5 display definitions
   ========================================================================== */

/**
 * Correct `block` display not defined in IE 8/9.
 */

article,
aside,
details,
figcaption,
figure,
footer,
header,
hgroup,
main,
nav,
section,
summary {
    display: block;
}

/**
 * Correct `inline-block` display not defined in IE 8/9.
 */

audio,
canvas,
video {
    display: inline-block;
}

/**
 * Prevent modern browsers from displaying `audio` without controls.
 * Remove excess height in iOS 5 devices.
 */

audio:not([controls]) {
    display: none;
    height: 0;
}

/**
 * Address styling not present in IE 8/9.
 */

[hidden] {
    display: none;
}

/* ==========================================================================
   Base
   ========================================================================== */

/**
 * 1. Set default font family to sans-serif.
 * 2. Prevent iOS text size adjust after orientation change, without disabling
 *    user zoom.
 */

html {
    font-family: sans-serif; /* 1 */
    -ms-text-size-adjust: 100%; /* 2 */
    -webkit-text-size-adjust: 100%; /* 2 */
}

/**
 * Remove default margin.
 */

body {
    margin: 0;
}

/* ==========================================================================
   Links
   ========================================================================== */

/**
 * Address `outline` inconsistency between Chrome and other browsers.
 */

a:focus {
    outline: thin dotted;
}

/**
 * Improve readability when focused and also mouse hovered in all browsers.
 */

a:active,
a:hover {
    outline: 0;
}

/* ==========================================================================
   Typography
   ========================================================================== */

/**
 * Address variable `h1` font-size and margin within `section` and `article`
 * contexts in Firefox 4+, Safari 5, and Chrome.
 */

h1 {
    font-size: 2em;
    margin: 0.67em 0;
}

/**
 * Address styling not present in IE 8/9, Safari 5, and Chrome.
 */

abbr[title] {
    border-bottom: 1px dotted;
}

/**
 * Address style set to `bolder` in Firefox 4+, Safari 5, and Chrome.
 */

b,
strong {
    font-weight: bold;
}

/**
 * Address styling not present in Safari 5 and Chrome.
 */

dfn {
    font-style: italic;
}

/**
 * Address differences between Firefox and other browsers.
 */

hr {
    -moz-box-sizing: content-box;
    box-sizing: content-box;
    height: 0;
}

/**
 * Address styling not present in IE 8/9.
 */

mark {
    background: #ff0;
    color: #000;
}

/**
 * Correct font family set oddly in Safari 5 and Chrome.
 */

code,
kbd,
pre,
samp {
    font-family: monospace, serif;
    font-size: 1em;
}

/**
 * Improve readability of pre-formatted text in all browsers.
 */

pre {
    white-space: pre-wrap;
}

/**
 * Set consistent quote types.
 */

q {
    quotes: "\201C" "\201D" "\2018" "\2019";
}

/**
 * Address inconsistent and variable font size in all browsers.
 */

small {
    font-size: 80%;
}

/**
 * Prevent `sub` and `sup` affecting `line-height` in all browsers.
 */

sub,
sup {
    font-size: 75%;
    line-height: 0;
    position: relative;
    vertical-align: baseline;
}

sup {
    top: -0.5em;
}

sub {
    bottom: -0.25em;
}

/* ==========================================================================
   Embedded content
   ========================================================================== */

/**
 * Remove border when inside `a` element in IE 8/9.
 */

img {
    border: 5;
}

/**
 * Correct overflow displayed oddly in IE 9.
 */

svg:not(:root) {
    overflow: hidden;
}

/* ==========================================================================
   Figures
   ========================================================================== */

/**
 * Address margin not present in IE 8/9 and Safari 5.
 */

figure {
    margin: 0;
}

/* ==========================================================================
   Forms
   ========================================================================== */

/**
 * Define consistent border, margin, and padding.
 */

fieldset {
    border: 6px solid #050505;
    margin: 0 2px;
    padding: 0.35em 0.625em 0.75em;
}

/**
 * 1. Correct `color` not being inherited in IE 8/9.
 * 2. Remove padding so people aren't caught out if they zero out fieldsets.
 */

legend {
    border: 0; /* 1 */
    padding: 0; /* 2 */
}

/**
 * 1. Correct font family not being inherited in all browsers.
 * 2. Correct font size not being inherited in all browsers.
 * 3. Address margins set differently in Firefox 4+, Safari 5, and Chrome.
 */

button,
input,
select,
textarea {
    font-family: inherit; /* 1 */
    font-size: 100%; /* 2 */
    margin: 0; /* 3 */
}

/**
 * Address Firefox 4+ setting `line-height` on `input` using `!important` in
 * the UA stylesheet.
 */

button,
input {
    line-height: normal;
}

/**
 * Address inconsistent `text-transform` inheritance for `button` and `select`.
 * All other form control elements do not inherit `text-transform` values.
 * Correct `button` style inheritance in Chrome, Safari 5+, and IE 8+.
 * Correct `select` style inheritance in Firefox 4+ and Opera.
 */

button,
select {
    text-transform: none;
}

/**
 * 1. Avoid the WebKit bug in Android 4.0.* where (2) destroys native `audio`
 *    and `video` controls.
 * 2. Correct inability to style clickable `input` types in iOS.
 * 3. Improve usability and consistency of cursor style between image-type
 *    `input` and others.
 */

button,
html input[type="button"], /* 1 */
input[type="reset"],
input[type="submit"] {
    -webkit-appearance: button; /* 2 */
    cursor: pointer; /* 3 */
}

/**
 * Re-set default cursor for disabled elements.
 */

button[disabled],
html input[disabled] {
    cursor: default;
}

/**
 * 1. Address box sizing set to `content-box` in IE 8/9.
 * 2. Remove excess padding in IE 8/9.
 */

input[type="checkbox"],
input[type="radio"] {
    box-sizing: border-box; /* 1 */
    padding: 0; /* 2 */
}

/**
 * 1. Address `appearance` set to `searchfield` in Safari 5 and Chrome.
 * 2. Address `box-sizing` set to `border-box` in Safari 5 and Chrome
 *    (include `-moz` to future-proof).
 */

input[type="search"] {
    -webkit-appearance: textfield; /* 1 */
    -moz-box-sizing: content-box;
    -webkit-box-sizing: content-box; /* 2 */
    box-sizing: content-box;
}

/**
 * Remove inner padding and search cancel button in Safari 5 and Chrome
 * on OS X.
 */

input[type="search"]::-webkit-search-cancel-button,
input[type="search"]::-webkit-search-decoration {
    -webkit-appearance: none;
}

/**
 * Remove inner padding and border in Firefox 4+.
 */

button::-moz-focus-inner,
input::-moz-focus-inner {
    border: 0;
    padding: 0;
}

/**
 * 1. Remove default vertical scrollbar in IE 8/9.
 * 2. Improve readability and alignment in all browsers.
 */

textarea {
    overflow: auto; /* 1 */
    vertical-align: top; /* 2 */
}

/* ==========================================================================
   Tables
   ========================================================================== */

/**
 * Remove most spacing between table cells.
 */

table {
    border-collapse: collapse;
    border-spacing: 4;
}
</style>

    <style>
 /* Iconfonts
 * ============================ */
[class*="fontawesome-"]:before {
  font-family: "FontAwesome", sans-serif;
}

[class*="brandico-"]:before {
  font-family: "brandico", sans-serif;
}

/* Variables
 * ============================ */
/* Body
 * ============================ */
body {
  position: relative;
  font-family: "Lato", sans-serif;
  font-weight: 300;
  font-size: 1em;
  color: #cccccc;
}

/* Header
 * ============================ */
header {
  width: 100%;
  border-bottom: 1px solid #7cbae6;
  background: #1e1e1e;
  /* Logo */
  /* Cart link */
  /* Quantity Notification */
  /* Quantity Notification hidden when no items */
  /* Back button hidden by default */
  /* State changes when cart is active */
}
header a.logo {
  margin-left: 1em;
  text-transform: uppercase;
  text-decoration: none;
  color: #7cbae6;
  line-height: 4em;
}
header a.logo span {
  margin: 0 3px 0 3px;
  color: #9cdaf0;
}
header a.cart-link {
  float: right;
  padding-left: 1em;
  margin-right: 1em;
  border-left: 1px dotted #515151;
  line-height: 4em;
  text-decoration: none;
  color: white;
  transition: color 150ms ease-out;
}
header a.cart-link:hover {
  color: #7cbae6;
}
header a.cart-link:active, header a.cart-link .active {
  color: #9cdaf0;
}
header span.cart-text:before {
  margin: 5px;
}
header span.cart-text:before > span {
  display: block;
}
header span.cart-quantity {
  position: relative;
  top: -2px;
  left: 5px;
  display: inline-block;
  width: 22px;
  height: 22px;
  border-radius: 50%;
  background: #ff6633;
  font-size: 0.6em;
  line-height: 20px;
  text-align: center;
  color: white;
}
header .cart-quantity.empty {
  display: none;
}
header .returnToShop {
  display: none;
}
header a.cart-link.active {
  border: 0;
  /* Cart link gets hidden */
  /* Back button is displayed */
}
header a.cart-link.active span.cart-text {
  display: none;
}
header a.cart-link.active span.cart-quantity {
  display: none;
}
header a.cart-link.active span.returnToShop {
  position: absolute;
  right: -75px;
  display: block;
  padding: 0 10px;
  background: #1e1e1e;
  border-right: 1px dotted #444444;
}

/* Sliding Cart
 * ============================ */
.wrap {
  position: relative;
  box-shadow: 10px -10px 20px -10px rgba(0, 0, 0, 0.8);
  transition: all 200ms ease-out;
}

.wrap.active {
  right: 18em;
}

#cart {
  clear: both;
  overflow: hidden;
}

.js #cart {
  position: absolute;
  top: 0;
  right: 0;
  width: 18em;
  height: 100%;
}

/* Footer
 * ============================ */
footer {
  background: #111111;
  font-size: 0.85em;
  color: white;
}
footer p {
  margin: 0 1em;
  line-height: 3em;
  color: #515151;
}

/* Shop & Product Items
 * ============================ */
.product {
  position: relative;
  z-index: 1;
  float: left;
  width: 50%;
  height: 300px;
  overflow: hidden;
  background-position: center center;
  background-size: cover;
  /* Hide product descriptions */
  /* On hover, adds overlay on top of product image */
  /* On hover, fade in product descriptions */
  /* Styles for each shop item */
  /* "Add to Cart" Buttom with 3D transforms and keyframe animation (Works best in Chrome) */
}
.product > * {
  margin: 20px 25px;
  opacity: 0;
  transition: opacity 200ms ease-out;
}
.product:hover:before {
  position: absolute;
  z-index: -1;
  top: 0;
  display: inline-block;
  width: 100%;
  height: 300px;
  background: rgba(0, 0, 0, 0.8);
  content: "";
}
.product > * {
  margin: 20px 25px;
  opacity: 0;
  transition: opacity 200ms ease-out;
}
.product:hover > *, .product .active {
  opacity: 1;
}
.product h1 {
  padding: 15px 0;
  border-bottom: 1px dotted gray;
  font-weight: normal;
  font-size: 1.6em;
  color: #7cbae6;
}
.product p {
  margin-bottom: 30px;
  line-height: 1.5em;
}
.product .button {
  position: relative;
  display: block;
  width: 150px;
  height: 50px;
  text-align: center;
  perspective: 1000px;
  /* Button magic */
}
.product .button .price {
  position: absolute;
  z-index: 1;
  top: 2px;
  display: block;
  width: 50px;
  height: 46px;
  border-right: 1px solid #9cdaf0;
  border-radius: 2px 0 0 2px;
  background: white;
  line-height: 45px;
  color: #515151;
  transform: rotateY(0deg) translateZ(25px);
}
.product .button .addtocart {
  position: absolute;
  left: 48px;
  width: 100%;
  height: 100%;
  transform-style: preserve-3d;
  transform: translateZ(-100px);
  transition: transform 300ms;
  cursor: pointer;
}
.product .button .addtocart > div {
  position: absolute;
  display: block;
  width: 150px;
  height: 50px;
  border-radius: 0 2px 2px 0;
  line-height: 50px;
}
.product .button .addtocart > .add {
  background: white;
  color: #7cbae6;
  transform: rotateY(0deg) translateZ(25px);
  transition: background 150ms ease-out;
}
.product .button .addtocart > .add:hover {
  background: #7cbae6;
  color: white;
}
.product .button .addtocart > .added {
  background: #ff6633;
  color: white;
  transform: rotateX(90deg) translateZ(25px);
}
.product .button .addtocart.active {
  animation-name: rotate;
  animation-duration: 1s;
}

/* Cart & Cart Items
 * ============================ */
#cart {
  background: #222222;
}

#cart > h2 {
  height: 64px;
  padding-right: 1em;
  border-left: 1px dotted #515151;
  border-bottom: 1px solid #7cbae6;
  margin: 0;
  background: #2d2d2d;
  font-weight: normal;
  font-size: 1.2em;
  text-align: right;
  line-height: 64px;
}

/* Styles for each cart item */
.cart-items {
  padding: 0;
}

.cart-items > li {
  margin: 30px 20px 30px;
  border: 1px solid #333333;
  background: #202020;
  list-style: none;
}

.cart-product {
  position: relative;
  display: inline-block;
  height: 75px;
  width: 75px;
  background-image: url("http://cdn.shopify.com/s/files/1/0051/4802/products/MG_1785_1024x1024.jpg");
  background-size: cover;
  vertical-align: top;
}
.cart-product input.quantity {
  width: 75px;
  height: 75px;
  padding: 0;
  border: 0;
  border-right: 1px solid #333333;
  background: rgba(0, 0, 0, 0.5);
  font-size: 2.5em;
  line-height: 75px;
  text-align: center;
  color: white;
}

.cart-description {
  display: inline-block;
  height: 75px;
  width: 160px;
  margin-left: 10px;
  text-align: right;
  vertical-align: top;
}
.cart-description h3 {
  margin: 8px;
  font-size: 1em;
  color: #7cbae6;
}
.cart-description .subtotal {
  position: relative;
  display: inline-block;
  margin: 8px;
  font-size: 0.8em;
}

/* Styling for Total Costs */
.total {
  margin-top: 50px;
}

.total > * {
  display: block;
  padding-bottom: 10px;
  margin: 0 20px 10px 20px;
  font-size: 0.8em;
  text-align: left;
}

.total span {
  float: right;
  text-align: right;
}

.subtotalTotal {
  border-bottom: 1px dotted #515151;
}

.shipping {
  border-bottom: 1px dotted #515151;
}

.finalTotal {
  font-size: 1em;
  color: #7cbae6;
}

a.checkout {
  height: 35px;
  padding: 0;
  margin-top: 30px;
  border-radius: 3px;
  background: #247ebe;
  font-size: 1em;
  text-align: center;
  text-transform: uppercase;
  line-height: 35px;
  transition: background 150ms ease-out;
  cursor: pointer;
}
a.checkout:hover {
  background: #3c98da;
}
a.checkout.active {
  animation-name: shake;
  animation-duration: 800ms;
}

.error {
  display: none;
  text-align: center;
}

.error:after {
  display: block;
  font-size: 0.9em;
  text-transform: none;
  content: "Primero Seleccione Un Producto";
}

/* Media Queries
 * ============================ */
@media (max-width: 720px) {
  .product {
    width: 100%;
  }
}
@media (max-width: 420px) {
  /* Hide text in the cart link to save room */
  .cart-text > span {
    display: none;
  }
}
/* Keyframe Animations
 * ============================ */
@keyframes rotate {
  35% {
    transform: translateZ(-100px) rotateX(-90deg);
  }

  72% {
    transform: translateZ(-100px) rotateX(-90deg);
  }

  100% {
    transform: translateZ(-100px);
  }
}

@keyframes shake {
  0%, 100% {
    transform: translateX(0);
  }

  10%, 30%, 50%, 70%, 90% {
    transform: translateX(-5px);
  }

  20%, 40%, 60%, 80% {
    transform: translateX(5px);
  }
}

</style>

  <script src="js/prefixfree.min.js"></script>
  <script src="js/modernizr.js"></script>
  
  
    </head>
    <body>
        
        
          <div id='cart'>
  <h2>Sus Productos</h2>
  <ul class='cart-items'></ul>
  
  
   
  <div class='total'>
    <div class='subtotalTotal'>
      Subtotal
      <span>$0.00</span>
    </div>
    
    <div class='finalTotal'>
      Total
      <span>$0.00</span>
    </div>
              
      
                    <a class='checkout' id="BTNcomprar2">
                      Comprar
                    </a>
                     <br/>
                     
              <button id="BTNcomprar" name="BTNcomprar" type="submit" >Aceptar</button>
              
              
  </div>
</div>         
<div class='wrap' id='wrap'>
  <header>
    <a class='logo' href="indexClient.jsp">
    
      Atras
    </a>
    <a class='cart-link' href='#menu'>
      <span class='cart-text fontawesome-shopping-cart'>
        <span>Cart</span>
      </span>
      <span class='returnToShop'>&larr; Volver</span>
      <span class='cart-quantity empty'>0</span>
    </a>
  </header>
  <section class='shop'></section>
  <footer>
      
       
      
              <p>Seleccione Los Productos Que Desea Comprar</p><br/>
              <input type="text" name="CurrentTotalPrice" id="CurrentTotalPrice" /><br/>

              

                <input type="hidden" id="Button1" value="Get Employees" />
            
                <div id="output"></div>
  <br/><br/><br/><br/><br/><br/><br/> 
  
  
  
  
  
  
  <br/><br/><br/><br/><br/><br/><br/>

  </footer>
</div>
<!-- / Product Templates for Shop & Cart -->
<script id='productTemplate' type='text/template'>
  <div class="product">
  <h1></h1>
  <p></p>
  <div class="button">
  <div class="price"></div>
  <a class="addtocart">
  <div class="add" id="BTNcomprar1">Comprar</div>
  <div class="added">Comprado!</div>
  </a>
  </div>
  </div>
</script>
<script id='cartItem' type='text/template'>
  <li><div class="cart-product">
  <input class="quantity" value="1">
  </div><div class="cart-description">
  <h3></h3>
  <span class="subtotal"></span>
  </div></li>
</script>

  <script src='http://codepen.io/assets/libs/fullpage/jquery.js'></script>

  <script type="text/javascript">

      var ProductsCOunt = 0;
      var ProductsCOuntTWO = 0;

      $(document).ready(function () {




          //Event triggered when the button comprar is clicked
          $("#BTNcomprar").click(function (event) { 
  
          
          
              if ($("#CurrentTotalPrice").val() == "") {
                  alert("Debe Seleccionar Productos A Comprar");
                  return false;
              }
              else {


                  var items1 = $cart.children();

                  //gets the amount of selected products in cart
                  items1.each(function (index, item) {
                 
                 
                  
                  
                      var $item = $(item),
                       price = $item.data('subtotal');

                     
                       
                       
                      var Name1 = $item.find('h3').text();
  
                      
                      
                      
                      var price1 = $item.find('.subtotal').text();

                          

                      //sent the price of the product and the row to save it in an array

                      fillArrayPrices(price1);



                      //sent the name of the product and the row to save it in an array

                      fillArrayProducts(Name1);


                  });


                  SetProductPrices();
                   


              }
          });












          // Product data to be used in shop and in cart
          var products = {
              'Paleta': ['Paleta De Cerdo', "producto obtenido de las patas delanteras  del cerdo, salado en crudo y curado de forma natural.", 9000, 'images/Paleta1.jpg', 1],
              'Lomo': ['Lomo ', "producto obtenido de la carne del cerdo que están junto al espinazo y bajo las costillas.", 9000, 'images/Lomo1.jpg', 2],
              'Pezuña': ['Pezuña ', ".es una uña muy desarrollada, compuesta por queratina, que cubre los dedos de las patas en los animales.", 4000, 'images/Pezuna1.jpg', 3],
              'Osobuco': ['Osobuco', "El jarrete Con Hueso Del Cerdo.", 11000, 'images/Osobuco1.jpg', 4],
              'Chuleta': ['Chuleta', "Corte de carne realizado chope al espinado del cerdo que suele contener chope o parte de una vértebra.", 15000, 'images/Chuleta1.jpg', 5]
              // 'Pixelcat Shirt': ['Pixelcat Shirt', "Pixels are your friends. Show your bits in this super-comfy blue American Apparel tri-blend shirt with a pixelated version of your favorite aquatic feline", 25, 'images/page4-img1.png', 6]
          };

          // Populates shop with items based on template and data in var products

          var $shop = $('.shop');
          var $cart = $('.cart-items');

          for (var item in products) {
              var itemName = products[item][0],
        itemDescription = products[item][1],
        itemPrice = products[item][2],
        itemImg = products[item][3],
        itemId = products[item][4],
        $template = $($('#productTemplate').html());



              $template.find('h1').text(itemName);
              $template.find('p').text(itemDescription);
              $template.find('.price').text('$' + itemPrice);
              $template.css('background-image', 'url(' + itemImg + ')');

              $template.data('id', itemId);
              $template.data('name', itemName);
              $template.data('price', itemPrice);
              $template.data('image', itemImg);

              $shop.append($template);




          }

          // Checks quantity of a cart item on input blur and updates total
          // If quantity is zero, item is removed

          $('body').on('blur', '.cart-items input', function () {
              var $this = $(this),
        $item = $this.parents('li');
              if (+$this.val() === 0) {
                  $item.remove();
              } else {
                  calculateSubtotal($item);
              }
              updateCartQuantity();
              calculateAndUpdate();

          });

          // Add item from the shop to the cart
          // If item is already in the cart, +1 to quantity
          // If not, creates the cart item based on template

          $('body').on('click', '.product .add', function () {


              var items = $cart.children(),
        $item = $(this).parents('.product'),
        $template = $($('#cartItem').html()),
        $matched = null,
        quantity = 0;


              $matched = items.filter(function (index) {
                  var $this = $(this);
                  return $this.data('id') === $item.data('id');


              });

              if ($matched.length) {
                  quantity = +$matched.find('.quantity').val() + 1;
                  $matched.find('.quantity').val(quantity);
                  calculateSubtotal($matched);
              } else {
                  $template.find('.cart-product').css('background-image', 'url(' + $item.data('image') + ')');
                  $template.find('h3').text($item.data('name'));
                  $template.find('.subtotal').text('$' + $item.data('price'));

                  $template.data('id', $item.data('id'));
                  $template.data('price', $item.data('price'));
                  $template.data('subtotal', $item.data('price'));

                  $cart.append($template);


              }

              updateCartQuantity();
              calculateAndUpdate();

          });

          // Calculates subtotal for an item

          function calculateSubtotal($item) {

              var quantity = $item.find('.quantity').val(),
        price = $item.data('price'),
        subtotal = quantity * price;
              $item.find('.subtotal').text('$' + subtotal);
              $item.data('subtotal', subtotal);


          }







          // Clicking on the cart link opens up the shopping cart

          var $cartlink = $('.cart-link'), $wrap = $('#wrap');

          $cartlink.on('click', function () {
              $cartlink.toggleClass('active');
              $wrap.toggleClass('active');
              return false;
          });

          // Clicking outside the cart closes the cart, unless target is the "Add to Cart" button 

          $wrap.on('click', function (e) {
              if (!$(e.target).is('.add')) {
                  $wrap.removeClass('active');
                  $cartlink.removeClass('active');
              }
          });



          
          $("#BTNcomprar").mouseover(function (event) {
              
          items1.each(function (index, item) {
          var $item1 = $(item),
          //get the price of the selected product
          price = $item1.data('subtotal');
          subtotal += price;
                  
          });

          });
          


          // Calculates and updates totals, taxes, shipping



          function calculateAndUpdate() {




              var subtotal = 0,
        items = $cart.children(),
              // shipping not applied if there are no items
        shipping = items.length > 0 ? 5 : 0,  //<--- gets the amount of selected items
        tax = 0;
              items.each(function (index, item) {
                  var $item = $(item),
                  //get the price of the selected product
                   price = $item.data('subtotal');
                  subtotal += price;

                  // alert($item.data('subtotal'));
                  //var hihi = $item.find('h3').text();



              });

 






              $('.subtotalTotal span').text((subtotal));
              tax = 0;
              $('.finalTotal span').text((subtotal));
              $("#CurrentTotalPrice").val(subtotal);


              //////////////////////////////////////////////////////////////////////////7


              //if the total price equals to 0 it means that the user havent choosed any product yet 

              if ($("#CurrentTotalPrice").val() == 0) {
                  $("#CurrentTotalPrice").val("");
              }




          }

          //  Update the total quantity of items in notification, hides if zero

          function updateCartQuantity() {

              var quantities = 0,
        $cartQuantity = $('span.cart-quantity'),
        items = $cart.children();



              items.each(function (index, item) {
                  var $item = $(item),
          quantity = +$item.find('.quantity').val();
                  quantities += quantity;

              });

              if (quantities > 0) {
                  $cartQuantity.removeClass('empty');
              } else {
                  $cartQuantity.addClass('empty');
              }
              $cartQuantity.text(quantities);






          }


          //  Formats number into dollar format

          function formatDollar(amount) {
              return '$' + parseFloat(Math.round(amount * 100) / 100).toFixed(2);
          }

          // Restrict the quantity input field to numbers only

          $('body').on('keypress', '.cart-items input', function (ev) {
              var keyCode = window.event ? ev.keyCode : ev.which;
              if (keyCode < 48 || keyCode > 57) {
                  if (keyCode != 0 && keyCode != 8 && keyCode != 13 && !ev.ctrlKey) {
                      ev.preventDefault();
                  }
              }
          });

          // Trigger animation on Add to Cart button click

          $('.addtocart').on('click', function () {
              $(this).addClass('active');
              setTimeout(function () {
                  $('.addtocart').removeClass('active');
              }, 1000);
          });

          // Trigger error animation on Checkout button

          $('.checkout').on('click', function () {
              $(this).addClass('active');
              $('.error').css('display', 'block');
              setTimeout(function () {
                  $('.checkout').removeClass('active');
                  $('.error').css('display', 'none');
              }, 1000);
          });

      });
  
  </script>

  <script type="text/javascript">
      var SelectedProducts = new Array();
      var SelectedProductsPrices = new Array();
      var ProductsCount1 = 0;
      var amountString1 = "";

      
     
  function fillArrayProducts(productName) {    
  
    //fills the array with the name of the products
    SelectedProducts[this.ProductsCOunt] = productName;
     
     //plus 1 to the amount of products in the count so we can fill the array propertly
       ProductsCOunt = ProductsCOunt + 1;
      
  }

 
  function fillArrayPrices(productPrices) {  
  
     //fills the array with the price of the products 
      SelectedProductsPrices[this.ProductsCOunt] = productPrices;
    
      }
      
      
      
      
      
      
      
      
      
      
  //function created to set the total prices of the products into the array on the form confirm Compra


  function SetProductPrices() {
      
   var xMLHttpRequest = new XMLHttpRequest();
   
        
   var Amount4 = SelectedProductsPrices.length;

       
                var FunctionName2="";
                xMLHttpRequest.open("Post","ServletShoopingCart?ArrayAmount="+Amount4+"&FunctionName="+FunctionName2+" ",false);

        xMLHttpRequest.send(null);
        
         
         
       var ProductsCount3 = 0;  
      $.each(SelectedProductsPrices, function (index, value) {
           var str = value.toString();
            var lol = str.replace("$", "");
          var FunctionName1="SetProductPrices"; 
          xMLHttpRequest.open("Post","ServletShoopingCart?ProductPrice="+lol+"&FunctionName="+FunctionName1+"&ProductsCount="+ProductsCount3+"",false);
          xMLHttpRequest.send(null);
        ProductsCount3 = ProductsCount3 + 1;
      }); 
      
      
       var ProductsCount1 = 0;  
      $.each(SelectedProducts, function (index, value) {
          var FunctionName1="SetProductNames"; 
          xMLHttpRequest.open("Post","ServletShoopingCart?ProductName="+value+"&FunctionName="+FunctionName1+"&ProductsCount1="+ProductsCount1+"",false);
          xMLHttpRequest.send(null);
        ProductsCount1 = ProductsCount1 + 1;
      }); 
      
      
      
      
      //after making all the behind code procces in the servlet Shows the FACTURA form to consult the values and show them to the user
    location.href="Factura.jsp?NombreSede2='<%=NombreSede%>'";
   
 
 
 

 
 
 
 
 
 
    } 
</script>
        
        
    </body>
</html>


 

