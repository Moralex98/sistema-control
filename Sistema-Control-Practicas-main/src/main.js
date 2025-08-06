import './assets/main.css'

import { createApp } from 'vue'
import App from './App.vue'
import router from './router'
//style bootstrap
import '../node_modules/bootstrap/dist/js/bootstrap.bundle'

//styles PrimeVueig';
import PrimeVue from 'primevue/config';
import '@/assets/base.css'
import "primevue/resources/themes/aura-light-amber/theme.css"; //theme
import "primevue/resources/primevue.min.css"; //core CSS
import "primeicons/primeicons.css"; //icons


//importtar componetnes

//A
import Avatar from 'primevue/avatar';
import AvatarGroup from 'primevue/avatargroup';

//B
import Button from 'primevue/button';
//C

import Card from 'primevue/card/Card.vue';
import Checkbox from 'primevue/checkbox'
import  InputText  from 'primevue/inputtext';
import  Dropdown  from 'primevue/dropdown';

//I
import IconField from 'primevue/iconfield';
import InputIcon from 'primevue/inputicon';
import InputGroup from 'primevue/inputgroup';
import InputGroupAddon from 'primevue/inputgroupaddon';
import InputSwitch from 'primevue/inputswitch';
import InputMask from 'primevue/inputmask';
import InputNumber from 'primevue/inputnumber';

import Panel from 'primevue/panel';
import PanelMenu from 'primevue/panelmenu';
import Password from 'primevue/password';
import FloatLabel from 'primevue/floatlabel';




const app = createApp(App)

app.use(PrimeVue);

app.use(router)


  //importtamos Componmetes Prime - A
  app.component('Avatar', Avatar);
  app.component('AvatarGroup', AvatarGroup);
  //B
  app.component('Button', Button);
  //C
  
  app.component('Card', Card);
  app.component('Checkbox', Checkbox);
  //I
  app.component('IconField', IconField);
  app.component('InputGroup', InputGroup);
  app.component('InputGroupAddon', InputGroupAddon);
  app.component('InputIcon', InputIcon);
  app.component('InputMask', InputMask);
  app.component('InputNumber', InputNumber);
  app.component('InputSwitch', InputSwitch);
  app.component('Dropdown', Dropdown);
  app.component('Inputtext', InputText )
  
  //l
  app.component('FloatLabel', FloatLabel)
  //P
  app.component('Panel', Panel);
  app.component('PanelMenu', PanelMenu);
  app.component('Password', Password);
  

app.mount('#app')
