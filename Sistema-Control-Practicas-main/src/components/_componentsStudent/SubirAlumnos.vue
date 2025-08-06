¿<template>
    <div class="upload-container">
      <div
        class="drop-area"
        @dragover.prevent
        @drop="handleDrop"
        @click="openFileInput"
      >
        <p>Arrastra y suelta archivos aquí<br/> o haz clic para seleccionar archivos</p>
        <input
          ref="fileInput"
          type="file"
          style="display: none"
          @change="handleFileUpload"
        >
        <button @click="uploadFile">Subir archivo</button>
      </div>
      <div class="spacer"></div> <!-- Espacio entre los cuadros -->
      <div
        class="drop-area"
        @dragover.prevent
        @drop="handleDrop"
        @click="openFileInput"
      >
        <p>Arrastra y suelta archivos aquí<br/> o haz clic para seleccionar archivos</p>
        <input
          ref="fileInput"
          type="file"
          style="display: none"
          @change="handleFileUpload"
        >
        <button @click="uploadFile">Subir archivo</button>
      </div>
      <div class="spacer"></div> <!-- Espacio entre los cuadros -->
      <div
        class="drop-area"
        @dragover.prevent
        @drop="handleDrop"
        @click="openFileInput"
      >
        <p>Arrastra y suelta archivos aquí<br/> o haz clic para seleccionar archivos</p>
        <input
          ref="fileInput"
          type="file"
          style="display: none"
          @change="handleFileUpload"
        >
        <button @click="uploadFile">Subir archivo</button>
      </div>
    </div>
  </template>
  
  <script>
  export default {
    data() {
      return {
        file: null
      };
    },
    methods: {
      openFileInput() {
        this.$refs.fileInput.click();
      },
      handleDrop(event) {
        event.preventDefault();
        const files = event.dataTransfer.files;
        if (files.length > 0) {
          this.file = files[0];
        }
      },
      handleFileUpload(event) {
        this.file = event.target.files[0];
      },
      uploadFile() {
        if (this.file) {
          const formData = new FormData();
          formData.append('file', this.file);
  
          // Aquí podrías enviar el archivo a un servidor usando Axios u otra librería
          // axios.post('/url_del_servidor', formData)
          //   .then(response => {
          //     console.log(response.data);
          //   })
          //   .catch(error => {
          //     console.error(error);
          //   });
          
          // En este ejemplo, simplemente se muestra el nombre del archivo
          alert(`Archivo subido: ${this.file.name}`);
        } else {
          alert('Selecciona un archivo primero.');
        }
      }
    }
  };
  </script>
  
  <style scoped>
  .upload-container {
    display: flex;
    flex-wrap: wrap; /* Permite que los elementos se ajusten al tamaño del contenedor */
    align-items: center;
    justify-content: flex-start;
  }
  
  .drop-area {
    border: 2px dashed #ccc;
    padding: 10px;
    text-align: center;
    cursor: pointer;
    width: 200px;
    height: 150px;
    margin-right: 20px;
    text-align: left;
    position: relative; /* Permitir que el botón esté posicionado de forma absoluta */
  }
  
  .drop-area input[type="file"] {
    position: absolute;
    top: 0;
    left: 0;
    opacity: 0;
    width: 100%;
    height: 100%;
    cursor: pointer;
  }
  
  .drop-area button {
    position: absolute;
    bottom: 10px;
    left: 50%;
    transform: translateX(-50%);
  }
  
  .spacer {
    width: 20px; /* Espacio entre los cuadros */
  }
  </style>
  