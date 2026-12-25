<script setup>
    defineProps({
        registros: {
            type: Array,
            default: () => []
        }
    })

    defineEmits(['eliminar'])

    const formatearMoneda = (valor) => {
        return new Intl.NumberFormat('es-CO', {
            style: 'currency',
            currency: 'COP',
            minimumFractionDigits: 0
        }).format(valor)
    }
</script>

<template>
  <div class="tabla-container">
    <table v-if="registros.length > 0" class="tabla-inventario">
      <thead>
        <tr>
          <th>Tipo</th>
          <th>Fecha</th>
          <th>Producto</th>
          <th>Id Producto</th>
          <th>Nombre</th>
          <th>Cantidad</th>
          <th>Precio</th>
          <th>Cód Producto</th>
          <th>Factura</th>
          <th>Proveedor / Cliente</th>
          <th>Id Prov / Cli</th>
          <th>Forma Pago</th>
          <th>Id Forma Pago</th>
          <th>Categoría</th>
          <th>Id Categoria</th>
          <th>Unidad</th>
          <th>Ubicación</th>
          <th>Id Ubicación</th>
          <th>Marca</th>
          <th>Id Marca</th>
          <th>Observaciones</th>
          <th>Fecha Vencimiento</th>
          <th>Usuario</th>
          <th>Id Usuario</th>
          <th></th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="(reg, index) in registros" :key="index">
          <td>{{ reg.tipo }}</td>
          <td>{{ reg.fecha }}</td>
          <td>{{ reg.producto }}</td>
          <td>{{ reg.id_producto }}</td>
          <td>{{ reg.nombre }}</td>
          <td>{{ reg.cantidad }}</td>
          <td>{{ reg.precio}}</td>
          <td>{{ reg.codigo_producto }}</td>
          
          <td>{{ reg.factura }}</td>
          <td>{{ reg.proveedor }}</td>
          <td>{{ reg.id_proveedor }}</td>
          <td>{{ reg.forma_pago }}</td>
          <td>{{ reg.id_forma_pago }}</td>

          <td>{{ reg.categoria }}</td>
          <td>{{ reg.id_categoria}}</td>
          <td>{{ reg.unidad}}</td>
          <td>{{ reg.ubicacion }}</td>
          <td>{{ reg.id_ubicacion}}</td>
          <td>{{ reg.marca }}</td>
          <td>{{ reg.id_marca}}</td>
          <td>{{ reg.observaciones || '' }}</td>
          <td>{{ reg.fecha_vencimiento || '' }}</td>
          <td>{{ reg.usuario }}</td>
          <td>{{ reg.id_usuario }}</td>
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
</style>