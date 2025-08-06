<template>
  <div class="sidebar p-0 m-0">
    <div class="sidebar-header text-white py-3 px-4" style="background-color: #D4B012">
      <h3 class="m-0">Panel Estudiante</h3>
    </div>
    <ul class="nav flex-column">
      <li v-for="link in sidebarLinks" :key="link.name">
        <router-link :to="link.to" class="nav-link">{{ link.name }}</router-link>
      </li>
    </ul>
    <div class="p-3">
     <btn-log-out></btn-log-out>
    </div>
  </div>
</template>

<script>
import BtnLogOut from './BtnLogOut.vue';
export default {
  components: { BtnLogOut },
  data(){
    return{
      sidebarLinks: [
        { name: 'Alumno', to: '/InfoAlumnos' },
        { name: 'Fomulario carta de presentación', to: '/FormularioAlumnos' },
        { name: 'Empresas', to: '/EmpresasAlumnos'},
        { name: 'Fechas', to:  '/FechasAlumnos'},
        { name: 'Subir', to:  '/SubirAlumnos'}
          //adminservicios
        //{ name: 'Prácticas', to: '/cPanelAdmin/Practices' }, // Ejemplo de otro enlace
       // { name: 'Proyectos', to: '/cPanelAdmin/Projects' }, // Ejemplo de otro enlace
       //Reportes
       //Settings
        // Otros enlaces del sidebar
      ],
    }
  },
  methods: {
    logout() {
      // Lógica para cerrar sesión
      // Por ejemplo, podrías llamar a un método de cerrar sesión de tu módulo de autenticación
      this.$router.push('/login'); // Redirigir a la página de inicio de sesión
    }
  }
}
</script>

<style scoped>
.sidebar {
 height: 100%;
  width: 100%;
  display: flex;
  flex-direction: column;
  background-color: transparent;/* #f8f9fa*/
  border-right: 2px solid white;
  background-color: #002E63;
}

.nav-link {
  padding: 30px;
  /*color: #495057;*/
  font-weight: 400;
  color: white;
}

.nav-link:hover {
  background-color:gray
}

.btn-logout {
  border-radius: 0;
}

.btn-logout:hover {
  background-color: #dc3545;
}
</style>
