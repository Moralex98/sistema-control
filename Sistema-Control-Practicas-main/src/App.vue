<template>
  <div class="app">
    <RouterView />
    <footer-general></footer-general>
  </div>
</template>

<script>
window.addEventListener('mouseover', initLandbot, { once: true });
window.addEventListener('touchstart', initLandbot, { once: true });

var myLandbot;
function initLandbot() {
  if (!myLandbot) {
    var s = document.createElement('script'); s.type = 'text/javascript'; s.async = true;
    s.addEventListener('load', function() {
      myLandbot = new Landbot.Popup({
        configUrl: 'https://storage.googleapis.com/landbot.site/v3/H-2107528-8WLOSNK93RZHE9H8/index.json',
      });
    });
    s.src = 'https://cdn.landbot.io/landbot-3/landbot-3.0.0.js';
    var x = document.getElementsByTagName('script')[0];
    x.parentNode.insertBefore(s, x);
  }
}
</script>

<style>
.app {
  min-height: 100vh;
  padding-bottom: 100px; /* Ajusta esto al tamaño del footer */
  position: relative;
  background-color: #002E63; /* Fondo azul oscuro para toda la página */
}
</style>

