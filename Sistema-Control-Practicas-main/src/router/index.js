import { createRouter, createWebHistory } from 'vue-router'
import PanelAdminView from '@/views/_viewsAdmin/PanelAdminView.vue'
import PanelStudentView from '@/views/_viewsStudent/PanelStudentView.vue'
import { isAuthenticated,  getRolName } from '@/auth/Auth'
import WelcomePage from '@/views/WelcomePage.vue'
import LoginPage from '@/views/LoginPage.vue'
import ManagerUsers from '@/components/_componentsAdmin/ManagerUsers.vue'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path:'/',
      name: 'WelcomePage',
      component: WelcomePage,
    },
    {
      path: '/login',
      name: 'login',
      component: LoginPage
    },
    {
      path: '/cPanelAdmin',
      name: 'PanelAdminView',
      component: PanelAdminView,
      meta:{
        requiresAuth: true, isAdmin:true
      },
      
      children:[
        {
          path: '',
          name: 'Dashboard',
          component: () => import('@/views/_viewsAdmin/Dashboard.vue'),
          meta:{
            requiresAuth:true, isAdmin:true
          }
        },
        {
          path: '/ManagerUsers',
          name: 'Manager-users',
          component: ManagerUsers,
          meta: {requiresAuth:true, isAdmin: true}
          
        },
        {
          path:'/Home',
          name: 'home-page',
          component: () => import ('@/views/Home.vue')
        },
        {
          path: '/Fechas',
          name: 'Fechas',
          component: () => import('@/components/_componentsAdmin/Fechas.vue'),
          meta: {requiresAuth:true, isAdmin: true}
          
        },
        {
          path: '/Empresas',
          name: 'Empresas',
          component: () => import('@/components/_componentsAdmin/Empresas.vue'),
          meta: {requiresAuth:true, isAdmin: true}
          
        }
        /*
        {
          //path: '/fromulario'
        //componetes : fomulario
        },
        {
          //consultas
        },
        //demas rutas hijos del panelAdmin*/
      ]
    },
    {
      path: '/cPanelStudent',
      name: 'PanelStudentView',
      component: PanelStudentView,
      meta: { requiresAuth: true},
      children: [
        {
          path:'/Home',
          name: 'home-page',
          component: () => import ('@/views/Home.vue')
        },
        {
          path: '/FormularioAlumnos',
          name: 'FormularioAlumnos',
          component: () => import('@/components/_componentsStudent/Formularioalumno.vue'),
          meta:{requiresAuth:true, isStudent: true}
        },
        {
          path: '/EmpresasAlumnos',
          name: 'EmpresasAlumnos',
          component: () => import('@/components/_componentsStudent/EmpresasAlumnos.vue'),
          meta:{requiresAuth:true, isStudent: true}
        },
        {
          path: '/FechasAlumnos',
          name: 'FechasAlumnos',
          component: () => import('@/components/_componentsStudent/FechasAlumnos.vue'),
          meta:{requiresAuth:true, isStudent: true}
        },
        {
          path: '/SubirAlumnos',
          name: 'SubirAlumnos',
          component: () => import('@/components/_componentsStudent/SubirAlumnos.vue'),
          meta:{requiresAuth:true, isStudent: true}
        },
        {
          path: '/InfoAlumnos',
          name: 'InfoAlumnos',
          component: () => import('@/components/_componentsStudent/InfoAlumnos.vue'),
          meta:{requiresAuth:true, isStudent: true}
        }
      
   
       /* {
          //path: '/RegistrarPrograma',
          //component:
        }*/
      ]
    },
    {
      path: '/about',
      name: 'about',
      // route level code-splitting
      // this generates a separate chunk (About.[hash].js) for this route
      // which is lazy-loaded when the route is visited.
     // component: () => import('../views/AboutView.vue')
    }
  ]

});

const TEST_MODE = true; // Cambia a false para reactivar la autenticación

//cargamos el scrip PAra COntrolar las rutas de Sesion deacuedo
router.beforeEach((to, from, next) => {
  if (TEST_MODE) {
    console.warn("MODO PRUEBA: Se omite autenticación y roles");
    next(); 
    return; 
  }

  if (to.meta.requiresAuth) {
    if (isAuthenticated()) {
      const userData = getRolName();
      alert('ROL_NAME = ', userData);
      if (userData) {
        if (userData === 'ROL_ADMIN' && to.meta.isAdmin) {
          alert('Redirigiendo al Admin');
          next();
          alert('Admin redirigido al panel');
        } else if (userData === 'ROL_STUDENT' && to.meta.isStudent) {
          next();
        } else {
          console.error('Usuario no autorizado:', userData);
          alert('Usuario no autorizado:', userData);
          next('/login');
        }
      } else {
        console.error('Datos de usuario no encontrados');
        next('/login');
      }
    } else {
      next('/');
    }
  } else {
    next();
  }
});


export default router
