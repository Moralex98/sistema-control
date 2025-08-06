<template>
  <div class="welcome-page">
    <div class="card-content">
      <h1>Bienvenido al sistema de Prácticas Profesionales</h1>
      <p>Por favor, inicia sesión para continuar.</p>
      <router-link to="/login">
        <Button severity="info" label="INICIAR SESIÓN" class="login-button"></Button>
      </router-link>
    </div>
  </div>
</template>

<script>
export default {
  name: 'WelcomePage'
}
</script>

<style scoped>
html, body {
  margin: 0;
  padding: 0;
  height: 100%;
  background-color: #002E63; /* Fondo azul oscuro para toda la página */
}

.welcome-page {
  text-align: center;
  color: white;
  padding: 40px 20px;
  min-height: 100vh; /* Asegura que el contenedor cubra al menos toda la altura de la ventana */
  display: flex;
  justify-content: center;
  align-items: center;
  background-color: #002E63; /* Fondo azul oscuro para el contenedor */
}

.card-content {
  background-color: #002E63; /* Fondo azul oscuro para el cuadro */
  color: white;
  padding: 40px;
  text-align: center;
  border-radius: 0; /* Esquinas no redondeadas */
}

.card-content h1 {
  font-size: 2rem;
  margin-bottom: 20px;
  color: rgb(212, 176, 18); /* Texto de encabezado dorado */
}

.card-content p {
  margin-bottom: 2rem;
  font-size: 1.2rem;
}

.login-button {
  background-color: rgb(212, 176, 18); /* Fondo del botón dorado */
  border: none;
  color: rgb(37, 40, 80); /* Texto del botón oscuro */
  padding: 10px 20px;
  font-size: 1.1rem;
  border-radius: 0; /* Esquinas no redondeadas */
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.login-button:hover {
  background-color: #b8a212; /* Color más oscuro para el hover */
}
</style>