<script setup>
name: 'home-page'
import { ref } from "vue";
import c_practicasDatos from '@/components/_componentsAdmin/c_practicasDatos.vue'
import c_servicioDatos from '@/components/_componentsAdmin/c_servicioDatos.vue'



const date = ref(new Date("2000-01-01")); // Establecer la fecha por defecto

const items = ref([

    {
    label: 'Documentos',
    icon: 'pi pi-copy',
    items: [
        {
            label: 'Requisitoas',
            icon: 'pi pi-comments'
            
        },
        {
            label: 'INE',
            icon: 'pi pi-id-card'
            
        },
        {
            label: 'Telefono Personal',
            icon: 'pi pi-whatsapp'
            
        },
        {
            label: 'correo Unach',
            icon: 'pi pi-envelope'
            
        }
        
    ]

    

    }

])
</script>

<template>
<Panel class="Header">

    <PanelMenu :model="items" class="w-full md:w-15rem "/>
    
    <Card>
        <template #content>
            <c-practicas-datos></c-practicas-datos>
        </template>
    </Card>

    <Card>
        <template #content>
            <c-servicio-datos></c-servicio-datos>
        </template>
    </Card>

    


</Panel>


</template>
<style scoped>

</style>