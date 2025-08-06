<template>
  <div class="c-login">
    <div class="centered">
      <div class="w-100 mb-3">
        <img class="logo" src="//www.educa-t.unach.mx/pluginfile.php/1/theme_academi/logo/1707405045/Escudo_y_logo_juntos_dorado.png" alt="Logo UNACH">
        <h3>Sistema Central de Autenticación</h3>
      </div>
      <div class="card-body">
        <div class="c-input">
          <label for="email" class="c-label">Correo</label>
          <InputText id="email" v-model="email" type="text" class="input-field" />
        </div>
        <div class="c-input">
          <label for="password" class="c-label">Contraseña</label>
          <InputText id="password" v-model="password" type="password" class="input-field" />
        </div>
        <button @click="login" class="btn-login mt-2">
          <i class="pi pi-user"></i> Iniciar Sesión
        </button>
      </div>
      <div>
        <small><a href="#" class="forgot-password">¿Olvidaste tu contraseña?</a></small>
      </div>
    </div>
  </div>
</template>

<script>
import { handleLogin } from '../auth/Auth'
import InputText from 'primevue/inputtext';
import { getToken,  getRolName } from '@/auth/Auth'

export default {
  components:{
    InputText
    
  },
  name: 'login',
  data() {
    return {
      username: 'usr_pepe',
      password: 'usr_pepe'
    };
  },
  methods: {
    async login() {
      try {
        const {token, rolName} = await handleLogin(this.username, this.password);

        alert('ALERT EN LOGIN PAGE : ', token, rolName);
        //console.log(JSON.stringify(getToken), JSON.stringify(getRolName));
        // Redireccionar al panel correspondiente
        const rol = getRolName();
        if (rol === 'ROL_ADMIN') {
          this.$router.push('/cPanelAdmin');
          alert('Redirigiendo al Panel Admin')
        } else if (rol === 'ROL_STUDENT') {
          alert('Redirigiendo al Panel Estudiante')
          this.$router.push('/cPanelStudent');
        }
      } catch (error) {
        alert('Error al iniciar sesión:', error.message);
        console.error('Error al iniciar sesión:', error.message);
      }
    }
  }
}
</script>

<style scoped>
.c-login {
  height: 100vh;
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  background-color: #002E63; /* Fondo azul oscuro */
}

.centered {
  width: 100%;
  max-width: 450px;
  background-color: white;
  padding: 2rem;
  border-radius: .5rem;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
  text-align: center;
  color: rgb(37, 40, 80); /* Texto azul oscuro */
}

.logo {
  max-width: 150px;
  margin-bottom: 1rem;
}

.c-label {
  display: block;
  font-size: 1rem;
  margin-bottom: 0.5rem;
  color: rgb(37, 40, 80); /* Texto azul oscuro */
  text-align: left; /* Alinea el texto a la izquierda */
}

.c-input {
  margin-bottom: 1rem;
}

.input-field {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid rgb(37, 40, 80); /* Borde azul oscuro */
  border-radius: 0.25rem;
}

.input-field:focus {
  outline: none;
  border-color: rgb(212, 176, 18); /* Borde dorado al enfocar */
  box-shadow: 0 0 0 2px rgba(212, 176, 18, 0.2);
}

.btn-login {
  background-color: rgb(212, 176, 18); /* Fondo del botón dorado */
  border: none;
  color: rgb(37, 40, 80); /* Texto del botón azul oscuro */
  padding: 0.75rem 1.5rem;
  font-size: 1rem;
  border-radius: 0.25rem;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.btn-login:hover {
  background-color: #b8a212; /* Color más oscuro para el hover */
}

.forgot-password {
  color: rgb(212, 176, 18); /* Enlace dorado */
  text-decoration: none;
}

.forgot-password:hover {
  text-decoration: underline;
}
</style>