import { postJson } from './apiClient';

export function solicitarSiguienteAccion(respuestas) {
  return postJson('/api/siguiente', { respuestas });
}
