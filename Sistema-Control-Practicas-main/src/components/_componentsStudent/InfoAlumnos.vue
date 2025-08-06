<template>
    <div class="student-profile-card p-card p-5">
      <div class="card-header">
        <h3 class="card-title">Perfil del Alumno</h3>
        <h5 class="card-subtitle">Información detallada</h5>
      </div>
      <div class="card-body">
        <form class="student-info">
          <div class="info-row">
            <label class="info-label">Nombre:</label>
            <span class="info-value">Nombre del alumno</span>
          </div>
          <div class="info-row">
            <label class="info-label">Apellidos:</label>
            <span class="info-value">Apellidos del alumno</span>
          </div>
          <div class="info-row">
            <label class="info-label">Correo:</label>
            <span class="info-value">Correo del alumno</span>
          </div>
          <div class="info-row">
            <label class="info-label">Semestre:</label>
            <span class="info-value">Semestre</span>
          </div>
          <div class="info-row">
            <label class="info-label">Grupo:</label>
            <span class="info-value">Grupo</span>
          </div>
          <div class="info-row">
            <label class="info-label">Empresa:</label>
            <span class="info-value">Empresa</span>
          </div>
        </form>
      </div>
    </div>
  </template>
  
  <style>
  .student-profile-card {
    background-color: #fff;
    border: 1px solid #ddd;
    border-radius: 8px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    max-width: 1000px;
    max-height: auto;
    margin: auto;
  }
  
  .card-header {
    margin-bottom: 20px;
    border-bottom: 1px solid #f0f0f0;
    padding-bottom: 10px;
  }
  
  .card-title {
    color: #333;
    font-weight: bold;
    font-size: 1.5rem;
    margin: 0;
  }
  
  .card-subtitle {
    color: #555;
    font-size: 1rem;
    margin: 0;
  }
  
  .card-body {
    padding: 20px;
  }
  
  .student-info {
    display: flex;
    flex-direction: column;
  }
  
  .info-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 10px;
  }
  
  .info-label {
    font-weight: bold;
    color: #444;
  }
  
  .info-value {
    color: #666;
  }
  </style>
  