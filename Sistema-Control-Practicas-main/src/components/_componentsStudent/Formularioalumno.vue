<template>
  <div class="container">
    <div class="mt-5">
      <h2 class="mb-4">Datos del Alumno</h2>
      <form @submit.prevent="guardarDatosAlumno" class="row g-3">
        <!-- Formulario de datos del alumno -->
        <div class="col-md-6">
          <label for="nombre" class="form-label">Nombre(s)</label>
          <input type="text" class="form-control" id="nombre" v-model="nombre" required>
        </div>

        <div class="col-md-6">
          <label for="apellidoPaterno" class="form-label">Apellido paterno</label>
          <input type="text" class="form-control" id="apellidoPaterno" v-model="apellidoPaterno" required>
        </div>

        <div class="col-md-6">
          <label for="apellidoMaterno" class="form-label">Apellido materno</label>
          <input type="text" class="form-control" id="apellidoMaterno" v-model="apellidoMaterno" required>
        </div>

        <div class="col-md-6">
          <label for="matricula" class="form-label">Matricula</label>
          <input type="text" class="form-control" id="matricula" v-model="matricula" required>
        </div>

        <div class="col-md-6">
          <label for="correo" class="form-label">Correo institucional</label>
          <input type="text" class="form-control" id="correo" v-model="correo" required>
        </div>

        <div class="col-md-6">
          <label for="semestre" class="form-label">Semestre</label>
          <input type="text" class="form-control" id="semestre" v-model="semestre" required>
        </div>

        <div class="col-md-6">
          <label for="grupo" class="form-label">Grupo</label>
          <input type="text" class="form-control" id="grupo" v-model="grupo" required>
        </div>

        <div class="col-md-6">
          <label for="licenciatura" class="form-label">Licenciatura</label>
          <input type="text" class="form-control" id="licenciatura" v-model="licenciatura" required>
        </div>

        <!-- Más campos existentes aquí -->

        <div class="col-12">
          <button type="submit" class="btn btn-primary">Guardar Datos del Alumno</button>
        </div>
      </form>
    </div>

    <div class="mt-5">
      <h2 class="mb-4">Datos de la Empresa</h2>
      <form @submit.prevent="guardarDatosEmpresa" class="row g-3">
        <!-- Formulario de datos de la empresa -->
        <div class="col-md-6">
          <label for="nombreEmpresa" class="form-label">Empresa</label>
          <input type="text" class="form-control" id="nombreEmpresa" v-model="nombreEmpresa" required>
        </div>

        <div class="col-md-6">
          <label for="nombreDestinatario" class="form-label">Nombre del destinatario</label>
          <input type="text" class="form-control" id="nombreDestinatario" v-model="nombreDestinatario" required>
        </div>

        <div class="col-md-6">
          <label for="numHoras" class="form-label">Núm. de horas</label>
          <input type="text" class="form-control" id="numHoras" v-model="numHoras" required>
        </div>
        <!-- Más campos existentes aquí -->

        <div class="col-12">
          <button type="submit" class="btn btn-primary">Guardar Datos de la Empresa</button>
        </div>
      </form>
    </div>

    <div class="mt-5">
      <button @click="generarPDF" class="btn btn-success">Generar Carta de Presentación</button>
    </div>
  </div>
</template>

<script>
import jsPDF from 'jspdf';

export default {
  // Arreglo para guardar los datos del formulario temporalmente. 
  data() {
    return {
      datosAlumno: [],
      nombre: '',
      apellidoPaterno: '',
      apellidoMaterno: '',
      matricula: '',
      correo: '',
      semestre: '',
      grupo: '',
      licenciatura: '',
      numHoras: '',
      nombreEmpresa: '',
      nombreDestinatario: ''
    };
  },
  methods: {
    guardarDatosAlumno() {
       // Los datos ya están guardados en 'datos'
    },
    guardarDatosEmpresa() {
      // Los datos ya están guardados en 'datos'
    },
    generarPDF() {
        const doc = new jsPDF({
        orientation: 'portrait',
        unit: 'in',
        format: 'letter'
      }); // Hacer tamaño carta el pdf. 
      
      // Encabezado
      doc.setFontSize(10);
      doc.text("UNIVERSIDAD AUTÓNOMA DE CHIAPAS", 0.5, 0.75);
      doc.text("RECTORÍA", 0.5, 1); // Agregar "RECTORÍA" debajo del encabezado.

      //Título
      doc.setFont("Arial");
      doc.setFontSize(18);
      doc.text("Carta de Presentación",
                doc.internal.pageSize.width / 2, 
                doc.internal.pageSize.height - 9.5,
                {align: 'center'});

      // Firma del Alumno
      doc.setFont("Arial");
      doc.setFontSize(12);
      doc.text("____________________________",
                doc.internal.pageSize.width / 2, 
                doc.internal.pageSize.height - 2.3,
                {align: 'center'});
      doc.text("Firma del Alumno",
                doc.internal.pageSize.width / 2, 
                doc.internal.pageSize.height - 2,
                {align: 'center'});
      
      // Pie de página con fuente Arial y tamaño 7
      doc.setFont("Arial");
      doc.setFontSize(7);
      doc.text("Boulevard Belisario Domínguez. Km 1081, Sin Número | Terán Tuxtla Gutiérrez, Chiapas. México. C.P. 29050 | Teléfono (961) 617 80 00 ext. 5001, 5002 y 5003 | www.unach.mx", 
               doc.internal.pageSize.width / 2, 
               doc.internal.pageSize.height - 0.4,
               {align: 'center'});
      
      let yPos = 2.5;
      // Imprimir |Datos del alumno| en el PDF
      doc.setFontSize(14);
      doc.text("Datos del Alumno", 0.5, yPos);
      yPos += 0.5;
      doc.setFontSize(12);
      const datosAlumno = {
        "Alumno": this.nombre,
        "Apellido paterno": this.apellidoPaterno,
        "Apellido materno": this.apellidoMaterno,
        "Matricula": this.matricula,
        "Licenciatura": this.licenciatura,
        "Semestre": this.semestre,
        "Grupo": this.grupo,
        "Correo institucional": this.correo
      };
      Object.keys(datosAlumno).forEach(key => {
        doc.text(`${key}: ${datosAlumno[key]}`, 0.5, yPos);
        yPos += 0.25;
      });

      // Imprimir |Datos de la empresa| en el PDF
      yPos += 0.5;
      doc.setFontSize(14);
      doc.text("Datos de la Empresa", 0.5, yPos);
      yPos += 0.5;
      doc.setFontSize(12);
      const datosEmpresa = {
        "Empresa": this.nombreEmpresa,
        "Nombre del destinatario": this.nombreDestinatario,
        "Horas a realizar": this.numHoras
      };
      Object.keys(datosEmpresa).forEach(key => {
        doc.text(`${key}: ${datosEmpresa[key]}`, 0.5, yPos);
        yPos += 0.25;
      });

      // Genera el PDF con nombre cartaPresentación + "Nombre del Alumno". 
      //doc.save(`cartaPresentación_${this.datos.nombre}.pdf`);
      doc.save("cartaPresentación.pdf");
    }
  }
};
</script>

<style scoped>
/* Estilos CSS personalizados aquí si es necesario */
.form-label {
  color: black;
  font-weight: bold;
}
</style>