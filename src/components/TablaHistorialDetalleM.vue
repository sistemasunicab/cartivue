<script setup>
    defineProps({
        registros: {
            type: Array,
            default: () => []
        },
        modo: String
    })

    defineEmits(['eliminar', 'editar'])
</script>

<template>
  <div class="tabla-container">
    <table v-if="registros.length > 0" class="tabla-inventario">
      <thead>
        <tr>
          <th>Animal</th>
          <th>Id Animal</th><!-- id_historial -->
          <th>Fecha Vacunación</th>
          <th>Vacuna</th>
          <th>Fecha Desparacitación</th>
          <th>Parásito</th>
          <th>Fecha Vitaminas</th>
          <th>Vitamina</th>
          <th>Usuario</th>
          <th>Id Usuario</th>
          <th>Observaciones</th>
          <th>Fecha</th>
          <th></th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="(reg, index) in registros" :key="index">
          <td>{{ reg.animal }}</td>
          <td>{{ reg.id_historial }}</td>
          <td>{{ reg.fecha_vacunacion }}</td>
          <td>{{ reg.vacuna }}</td>
          <td>{{ reg.fecha_desparacitacion }}</td>
          <td>{{ reg.parasito }}</td>
          <td>{{ reg.fecha_vitaminas }}</td>
          <td>{{ reg.vitamina }}</td>
          <td>{{ reg.usuario }}</td>
          <td>{{ reg.id_usuario }}</td>
          <td>{{ reg.observaciones }}</td>
          <td>{{ reg.fecha }}</td>
          <td>
            <button v-if="modo === 'consultar'" class="btn-editar" @click="$emit('editar', reg)" title="Editar">
              <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 20h9"></path>
                <path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path>
              </svg>
            </button>
          </td>
          <td>
            <button class="btn-eliminar" @click="$emit('eliminar', index)" title="Eliminar">
              <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
                <line x1="18" y1="6" x2="6" y2="18"></line>
                <line x1="6" y1="6" x2="18" y2="18"></line>
              </svg>
            </button>
          </td>
        </tr>
      </tbody>
    </table>
    
    <p v-else class="tabla-vacia">No hay registros agregados</p>
  </div>
</template>

<style scoped>
    .tabla-container {
        width: 100%;
        max-width: 100%;    /* max, no min; relativo, no px */
        overflow-x: auto;
        border: 2px solid #2d5016;
        border-radius: 8px;
    }

    .tabla-inventario {
        width: max-content;
        border-collapse: collapse;
        font-size: 14px;
    }

    .tabla-inventario th {
        background: #31543C;
        color: white;
        padding: 12px 10px;
        text-align: left;
        font-weight: 600;
        white-space: nowrap;
    }

    .tabla-inventario td {
        padding: 10px;
        border-bottom: 1px solid #e0e0e0;
    }

    .tabla-inventario tbody tr:hover {
        background: #f5f5f5;
    }

    .negativo {
        color: #dc3545;
        font-weight: 600;
    }

    .btn-eliminar {
        width: 32px;
        height: 32px;
        border-radius: 50%;
        background: #dc3545;
        color: white;
        border: none;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s;
    }

    .btn-eliminar:hover {
        background: #b02a37;
        transform: scale(1.1);
    }

    .tabla-vacia {
        text-align: center;
        padding: 20px;
        color: #666;
        font-style: italic;
    }

    .btn-editar {
        width: 32px;
        height: 32px;
        border-radius: 50%;
        background: #1a5276;
        color: white;
        border: none;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.2s;
    }

    .btn-editar:hover {
        background: #154360;
        transform: scale(1.1);
    }
</style>