<template>
  <div>
    <div class="footer">
      <div class="container">
        <article class="mas-info">
          <h4 class="mb-4">Más información</h4>
          <ul>
            <li><a href="https://www.unach.mx/component/k2/profesional-superior-universitario">Profesional Superior Universitario</a></li>
            <li><a href="https://www.unach.mx/oferta-educativa/calendario-escolar">Calendario Escolar</a></li>
            <li><a href="https://www.unach.mx/component/k2/atento-aviso-2">Atento aviso</a></li>
            <li><a href="https://www.unach.mx/component/k2/centro-de-atencion-universitaria">Centro de Atención Universitaria</a></li>
          </ul>
        </article>
        <article class="contactanos">
          <div class="seccion-contactos">
            <div class="box">
              <p><small>Boulevard Belisario Domínguez, Km. 1081, Sin Número, Terán, Tuxtla Gutiérrez, Chiapas, México, 29050.</small></p>
            </div>
            <div class="box">
              <p>Teléfonos <small>Tel:52 (961) 617-8000</small></p>
            </div>
            <div class="box">
              <div class="logo-footer">
                <img style="max-height: 60px;" src="https://www.unach.mx/templates/unach-21/images/logo_unach_1.svg" alt="">
                <ul class="redes-sociales">
                  <li><a href="https://www.youtube.com/user/unachoficial"><i class="pi pi-youtube"></i></a></li>
                  <li><a href="https://twitter.com/comunica_unach"><i class="pi pi-twitter"></i></a></li>
                  <li><a href="https://www.facebook.com/comunicaunach/"><i class="pi pi-facebook"></i></a></li>
                  <li><a href="#"><i class="pi pi-instagram"></i></a></li>
                </ul>
              </div>
            </div>
          </div>
          <div class="box-1">
            <a href="http://www.uv.unach.mx/">Desarrollo en la CGUV</a>
            <a href="https://www.unach.mx/component/k2/terminos-y-condiciones-de-uso">Términos y Condiciones de Uso</a>
            <a href="https://transparencia.unach.mx/">Transparencia</a>
            <a href="https://www.unach.mx/avisos-de-privacidad">Avisos de Privacidad</a>
          </div>
        </article>
      </div>
      <div class="copyRight text-center w-100">
        <small>&copy; Universidad Autónoma de Chiapas</small>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FooterGeneral',
  data() {
    return {
      lastScrollTop: 0
    };
  },
  mounted() {
    window.addEventListener('scroll', this.handleScroll);
  },
  beforeUnmount() {
    window.removeEventListener('scroll', this.handleScroll);
  },
  methods: {
    handleScroll() {
      const footer = document.querySelector('.footer');
      const scrollTop = window.pageYOffset || document.documentElement.scrollTop;

      if (scrollTop > this.lastScrollTop) {
        // Scrolling down
        footer.classList.add('show-footer');
      } else {
        // Scrolling up
        footer.classList.remove('show-footer');
      }

      this.lastScrollTop = Math.max(scrollTop, 0); // Evita valores negativos
    }
  }
}
</script>

<style>
.footer {
  position: fixed;
  bottom: -630px;
  left: 0;
  width: 100%;
  background-color: #333; /* Ajusta el color de fondo */
  transition: bottom 1.5s ease; /* Suaviza la transición */
}

.show-footer {
  bottom: 0;
}

.container {
  display: flex;
  flex-direction: column;
  gap: 1rem;
  padding: 1rem;
}

.mas-info, .contactanos {
  margin-bottom: 0.5rem;
}

.mas-info ul {
  list-style-type: none;
  padding: 0;
}

.mas-info ul li {
  margin-bottom: 0.5rem;
}

.mas-info ul li a {
  text-decoration: none;
  color: white;
  font-size: 0.875rem;
}

.contactanos {
  margin-bottom: 0.5rem;
}

.seccion-contactos {
  display: flex;
  flex-direction: column;
  border-bottom: thin solid #ccc;
  padding: 0.5rem;
}

.box {
  width: auto;
  text-align: center;
  margin-bottom: 0.5rem;
}

.redes-sociales {
  display: flex;
  list-style-type: none;
  padding: 0;
  margin-top: 0.5rem;
}

.redes-sociales li {
  padding: 4px;
}

.redes-sociales li a {
  color: #ccc;
}

.logo-footer {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
}

.box-1 {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.box-1 a {
  color: #ccc;
  text-decoration: none;
  font-size: 0.875rem;
}

.copyRight {
  padding: 0.5rem;
  background-color: #222;
  color: white;
  font-size: 0.75rem;
}
</style>
