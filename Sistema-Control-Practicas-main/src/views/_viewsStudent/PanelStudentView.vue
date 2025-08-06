<template>
  <div id="layout-panel">
    <header id="header-panel" class="bg-none shadow">
      <nav class="navbar h-100">
        <div class="container-fluid">
          <div style="padding: 0.25rem; margin: 0 1rem">
            <span class="logo" style="margin-right: 2rem">
              <img
                src="//www.educa-t.unach.mx/pluginfile.php/1/theme_academi/logo/1707405045/Escudo_y_logo_juntos_dorado.png"
                alt="educa-t"
              />
            </span>
            <button @click="toggleShowBar" class="btn" type="button">
              <span class="navbar-toggler-icon" style="transition: 2s"></span>
            </button>
          </div>
          <div class="details-user">
            Estudiante
            <span><i class="pi pi-info-circle"></i></span>
          </div>
        </div>
      </nav>
    </header>

    <div id="main-panel" class="d-flex">
      <aside id="sidebar" :class="{ hidden: !sidebarVisible }" class="sidebar border-1">
        <!-- Contenido del sidebar -->
        <app-sidebar></app-sidebar>
      </aside>

      <main class="content-main bg-light" :class="{ expanded: !sidebarVisible }">
        <div class="content-renderized">
          <router-view></router-view>
        </div>
        <div class="content-footer">
          <app-footer></app-footer>
        </div>
      </main>
    </div>
  </div>
</template>
  
  <script>
import AppFooter from '@/components/AppFooter.vue'
import BtnLogOutVue from '@/components/BtnLogOut.vue'
import AppSidebar from '@/components/AppSidebar2.vue'
import Dashboard from '@/views/_viewsAdmin/Dashboard.vue'
export default {
  components: {
    AppFooter,
    AppSidebar
  },
  data() {
    return {
      sidebarVisible: true
    }
  },
  methods: {
    toggleShowBar() {
      this.sidebarVisible = !this.sidebarVisible
      document.getElementById('sidebar').style.transition = '5s'
    }
  }
}
</script>
  
  <style>
.content-footer {
  background-color: rgba(0, 0, 0, 0); /* Negro con 50% de opacidad */
}
</style>
  
  