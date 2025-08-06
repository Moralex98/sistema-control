import axios from 'axios';
import { ref } from 'vue';

const API_URL = 'http://localhost:4200/api/v1/api-SS-PP/auth';

// Función para iniciar sesión
export async function handleLogin(username, password) {
  const credenciales = {
    username,
    password
  }
  try {
    const response = await axios.post(`${API_URL}/login`, credenciales);
    alert('access successfull',response.data);
    console.log('Response', response.data);
    const {token, rolName} = response.data;
    console.log('Respuesta :'+ JSON.stringify(token));
    console.log('Respuesta ROL :', rolName);
    // Guardar los datos del usuario en el almacenamiento local
    localStorage.setItem('token', JSON.stringify(token));
    localStorage.setItem('rolName', rolName);
    return {token, rolName};
  } catch (error) {
    throw new Error('Error al iniciar sesión: ocasionado por', error.message);
  }
}

// Función para obtener los datos del usuario desde el almacenamiento local
export function getToken() {
  const TokenString = localStorage.getItem('token');
  alert('Funcion getToken :', TokenString);
  if (TokenString) {
    return JSON.parse(TokenString);
  } else {
    return null;
  }
}

export function getRolName() {
  const RolName = localStorage.getItem('rolName');
  if (RolName != null) {
    return RolName;
  } else {
    return null;
  }
}

// Función para verificar si el usuario está autenticado
export function isAuthenticated() {
  const userDataString = localStorage.getItem('token');
  if (userDataString === null || userDataString === '') {
    alert('No hay token');
  }
  else
  alert('autenticado');
  return userDataString !== null;
}

// Función para cerrar sesión
export function logout() {
  localStorage.removeItem('token');
}

