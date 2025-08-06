<template>
    <div class="p-card p-1 mb-2">
      <div class="card p-2">
        <div class="flex justify-content-center mb-4">
          <h4>Alumnos</h4>
        </div>
        <DataTable :value="Users" :paginator="true" rows="5">
          <Column field="Empresa" header="Empresa"></Column>
          <Column field="NombreE" header="Nombre Encargado"></Column>
          <Column field="ApellidosE" header="Apellidos Encargado"></Column>
          <Column field="Dirección" header="Dirección"></Column>
          <Column field="Estatus" header="Estatus"></Column>    
  
          
         
  
          
          <!-- Agregar columna para el botón de edición -->
          <Column header="Acciones">
            <template #body="{rowData}">
              <Button @click="openEditModal(rowData)" class="btn btn-primary">Editar</Button>
            </template>
          </Column>
        </DataTable>
      </div>
      <br>
      <Panel>
        <h2>Filtrar Empresa</h2>
        <div>
          <input v-model="searchQuery" placeholder="Buscar alumno">
          <div v-if="searchQuery" class="filtered-results">
            <div v-for="alumno in filteredAlumnos" :key="alumno.idAlumno">
              {{ alumno.nombre_alumno }} {{ alumno.apellidos_alumno }}
            </div>
            <div v-if="filteredAlumnos.length === 0" class="no-results">No se encontraron resultados</div>
          </div>
        </div>
      </Panel>
   <!-- Modal de edición -->
    <Dialog :visible.sync="showModal" header="Editar Alumno" @hide="closeModal" class="p-3">
      <form @submit.prevent="updateAlumno">
        <!-- Campos de edición -->
        <div class="p-field">
          <label for="nombre">Nombre</label>
          <InputText id="nombre" v-model="editedAlumno.nombre" />
        </div>
        <div class="p-field">
          <label for="apellido">Apellid   o</label>
          <InputText id="apellido" v-model="editedAlumno.apellido" />
        </div>
        <!-- Otros campos de edición -->
        <Button type="submit" label="Guardar Cambios" class="mr-2"/>
        <Button type="button" label="Cancelar" class="p-button-secondary" @click="closeModal" />
      </form>
    </Dialog>
    </div>
  </template>
  
  <script>
  import Panel from 'primevue/panel'
  import DataTable from 'primevue/datatable'
  import { ConsultaGeneralService } from '@/services/ConsultaGeralService'
  import Column from 'primevue/column'
  import Dialog from 'primevue/dialog'
  import { ref } from 'vue'
  
  export default {
    name: 'Manager-users',
    components: {
      DataTable, Panel, Column, Dialog
    },
    data() {
      return {
        searchQuery: '',
        ArrayAlumnos: [],
        Users: null,
        showModal: false,
        editedAlumno: {
          empresa: '',
          direccion_emp:'',
          nombre_res: '',
          ape_resp: '',
          sexo: '',
          nombre_alum: '',
          ape_alum: '',
          grado_grupo: '',
          licenciatura: '',
          
          pp: false
          
        }
      }
    },
    mounted() {
      this.getAllusers();
    },
    methods: {
       closeModal() {
        // Cierra el modal de edición
        this.showModal = false;
      },
      getAllusers() {
        ConsultaGeneralService.getAlumnos().then((data) => {
          this.Users = data;
          this.ArrayAlumnos = data;
        }).catch((err) => {
          console.log('Ocurrio un Error al Obtener los datos de Alumnos');
        });
      },
      openEditModal(alumno) {
        this.editedAlumno = {
          /*/implementamos codig de actualizacion
          .empresa: alumno.empresa,
          direccion_empresa: alumno.direccion_emp,
          nombre_responsable: alumno.nombre_res,
          sexo_responsable: alumno.sexo,
          nombre_alumno: alumno.nombre_alum,
          apellidos_alumno: alumno.nombre_alum,
          grado_grupo: alumno.grado_grupo,
          licenciatura: alumno.licenciatura,
          servicio_social: alumno.ss,
          practica: alumno.pp*/
        };
        this.showModal = true;
      },
      updateAlumno() {
        
          // Aquí implementarías la lógica para actualizar el alumno en tu sistema
    // Por ejemplo, podrías enviar una solicitud PUT al servidor con los datos actualizados
    // ConsultaGeneralService.updateAlumno(this.editedAlumno.idAlumno, this.editedAlumno)
    //   .then(response => {
    //     // Manejar la respuesta del servidor si es necesario
    //   })
    //   .catch(error => {
    //     // Manejar errores si la solicitud falla
    //   });
  
    // Una vez completado, cierra el modal
        // Una vez completado, cierra el modal
        this.showModal = false;
      },
      closeModal() {
        // Cierra el modal de edición
        this.showModal = false;
      }
    },
    computed: {
      filteredAlumnos() {
        return this.ArrayAlumnos.filter((item) =>  
          item.nombre_alumno.toLowerCase().includes(this.searchQuery.toLowerCase())
        );           
      }
    }
  }
  </script>
  
  <style scoped>
  .filtered-results {
    margin-top: 10px;
  }
  
  .no-results {
    margin-top: 10px;
    color: red;
  }
  </style>
  