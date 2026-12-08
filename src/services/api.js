const API_BASE = import.meta.env.VITE_API_BASE

export async function apiGet(endpoint) {
  //const response = await fetch(`/api/${endpoint}`, {
  const response = await fetch(`${API_BASE}/${endpoint}`, {
    method: 'GET',
    headers: {
      'Accept': 'application/json'
    }
  })

  if (!response.ok) {
    throw new Error(`Error del servidor: ${response.status}`)
  }

  return await response.json()
}

export async function apiPost(endpoint, datos) {
  //const response = await fetch(`/api/${endpoint}`, {
  const response = await fetch(`${API_BASE}/${endpoint}`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    },
    body: JSON.stringify(datos)
  })

  if (!response.ok) {
    throw new Error(`Error del servidor: ${response.status}`)
  }

  return await response.json()
}