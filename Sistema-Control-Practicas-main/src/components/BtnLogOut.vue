<template>
   <button @click="logout" class="btn btn-danger w-100">Cerrar Sesión</button>
</template>

<script>
import { logout } from '@/auth/Auth';

export default {
  methods: {
    logout() {
      logout(); // Llama al método de logout al hacer clic en el botón
      // Redirige al usuario a la página de inicio de sesión u otra página apropiada
      this.$router.push('/login');
    }
  }
}
</script>
