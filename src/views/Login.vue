<script setup>
    import { ref, reactive } from 'vue'
    import { useRouter } from 'vue-router'
    import { apiGet, apiPost } from '../services/api'

    const router = useRouter()
    const cargando = ref(false)
    const error = ref(null)
    const mostrarContrasena = ref(false)

    const form = reactive({
        email: '',
        password: ''
    })

    const login = async () => {
        cargando.value = true
        error.value = null

        try {
            const data = await apiPost('login.php', form)
            
            if (data.status === 'success') {
                localStorage.setItem('usuario', JSON.stringify(data.data)) // Solo para mostrar el nombre en la UI
                router.push('/Inicio')
            } else {
                error.value = data.mensaje || 'Error de inicio de sesión'
            }
        } catch (err) {
            error.value = err.message
            console.error('Error de inicio de sesión:', err)
        } finally {
            cargando.value = false
        }
    }
</script>

<template>
  <div class="login-container">
    <div class="login-card">
      <div class="login-header">
        <img src="/src/assets/carti_explora.png" alt="CARTI EXPLORA" class="logo">
        <h1>SysData CARTI</h1>
        <p>Inicie sesión para continuar</p>
      </div>

      <form @submit.prevent="login" class="login-form">
        <div class="form-group">
          <label for="email">Email</label>
          <input 
            id="email" 
            v-model="form.email" 
            type="email" 
            placeholder="correo@ejemplo.com"
            required
            autocomplete="email"
          >
        </div>

        <div class="form-group">
          <label for="password">Contraseña</label>
          <div class="input-wrapper">
            <input 
                id="password" 
                v-model="form.password" 
                :type="mostrarContrasena ? 'text' : 'password'" 
                placeholder="Ingrese su contraseña"
                required
                autocomplete="current-password"
            >
            <button type="button" class="toggle-password" @click="mostrarContrasena = !mostrarContrasena">
                <!-- Ojo abierto -->
                <svg v-if="!mostrarContrasena" xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle></svg>
                <!-- Ojo cerrado -->
                <svg v-else xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path><line x1="1" y1="1" x2="23" y2="23"></line></svg>
            </button>
          </div>
        </div>

        <p v-if="error" class="error-msg">{{ error }}</p>

        <button type="submit" class="btn-login" :disabled="cargando">
          {{ cargando ? 'Ingresando...' : 'Ingresar' }}
        </button>
      </form>
    </div>
  </div>
</template>

<style scoped>
    .login-container {
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        /* background: linear-gradient(135deg, #2d5016 0%, #3a6b1e 100%); */
        background-color: #31543C;
        padding: 20px;
    }

    .login-card {
        background: white;
        border-radius: 16px;
        padding: 40px;
        width: 100%;
        max-width: 420px;
        box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
    }

    .login-header {
        text-align: center;
        margin-bottom: 30px;
    }

    .logo {
        width: 40%;
        margin-bottom: 15px;
        background-color: #31543C;
        border-radius: 3%;
    }

    .login-header h1 {
        color: #2d5016;
        font-size: 28px;
        margin-bottom: 8px;
    }

    .login-header p {
        color: #666;
        font-size: 14px;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-group label {
        display: block;
        color: #333;
        font-weight: 600;
        margin-bottom: 8px;
        font-size: 14px;
    }

    .form-group input {
        width: 100%;
        padding: 12px 45px 12px 15px;
        border: 2px solid #e0e0e0;
        border-radius: 8px;
        font-size: 15px;
        transition: border-color 0.2s;
        box-sizing: border-box;
    }

    .form-group input:focus {
        outline: none;
        border-color: #2d5016;
    }

    .error-msg {
        color: #dc3545;
        background: #ffebee;
        padding: 12px;
        border-radius: 8px;
        font-size: 14px;
        margin-bottom: 15px;
        text-align: center;
    }

    .btn-login {
        width: 100%;
        padding: 14px;
        background: #2d5016;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: background 0.2s;
    }

    .btn-login:hover:not(:disabled) {
        background: #1e3a0f;
    }

    .btn-login:disabled {
        opacity: 0.7;
        cursor: not-allowed;
    }

    .input-wrapper {
        position: relative;
        display: flex;
        align-items: center;
    }

    .toggle-password {
        position: absolute;
        right: 12px;
        background: none;
        border: none;
        cursor: pointer;
        color: #666;
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 4px;
        border-radius: 4px;
        transition: color 0.2s, background 0.2s;
    }

    .toggle-password:hover {
        color: #2d5016;
        background: rgba(0, 0, 0, 0.05);
    }
</style>