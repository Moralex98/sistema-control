<template>
  <div class="dashboard p-4">
    <h2><i class="pi pi-home"></i>Dashboard</h2>

    <div class="card m-5">
      <h1 class="InformacionDet">Informacion detallada</h1>
      <slot>
        <c-practicas-datos></c-practicas-datos>
      </slot>

      <c-servicio-datos></c-servicio-datos>
    </div>

    <div class="p-card">
      <h3><i class="pi pi-list m-1 p-1"></i> Resumen de fechas</h3>
      <ul class="p-list-unstyled">
        <li v-for="activity in recentActivity" :key="activity.id">
          {{ activity.message }}
        </li>
      </ul>
    </div>
    <div class="p-card mt-4">
      <h3><i class="pi pi-chart-bar p-1 m-1"></i> Estadísticas clave</h3>
      <ul class="p-list-unstyled">
        <li>Total de prácticas: {{ stats.totalPractices }}</li>
        <li>Proyectos en curso: {{ stats.ongoingProjects }}</li>
        <!-- Otros datos estadísticos -->
      </ul>
    </div>
    <!-- Otros elementos del dashboard -->
  </div>
</template>

<script>
import c_practicasDatos from '../../components/_componentsAdmin/c_practicasDatos.vue'
import c_servicioDatos from '../../components/_componentsAdmin/c_servicioDatos.vue'
export default {
  name: 'Dashboard',
  components: {
    c_practicasDatos,
    c_servicioDatos
  },
  data() {
    return {
      recentActivity: [], // Aquí cargaríamos los datos de la actividad reciente
      stats: {} // Aquí cargaríamos las estadísticas clave
    }
  },
  mounted() {
    // Simulación de carga de datos
    this.recentActivity = [
      { id: 1, message: 'Nueva práctica asignada a Estudiante A' },
      { id: 2, message: 'Nuevo proyecto creado: Proyecto X' }
      // Otros datos simulados
    ]
    this.stats = {
      totalPractices: 100,
      ongoingProjects: 20
      // Otros datos simulados
    }
  }
}
</script>

<style scoped>
/* Estilos para el dashboard */
.dashboard {
  max-width: 800px;
  margin: auto;
}

.p-card {
  margin-top: 20px;
}

.card {
  max-width: 1500px;
}

.InformacionDet{
  text-align: center;
}
</style>
