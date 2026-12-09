import { useCallback, useState } from 'react';
import { solicitarSiguienteAccion } from '../services/gameService';
import { GAME_STATES } from '../constants/game';

const DURACION_MINIMA_CARGA_MS = 450;

async function mantenerCargaVisible(desde) {
  const transcurrido = Date.now() - desde;
  const restante = DURACION_MINIMA_CARGA_MS - transcurrido;

  if (restante > 0) {
    await new Promise((resolve) => setTimeout(resolve, restante));
  }
}

export function useAkinoailu() {
  const [estado, setEstado] = useState(GAME_STATES.IDLE);
  const [respuestas, setRespuestas] = useState([]);
  const [accionActual, setAccionActual] = useState(null);
  const [error, setError] = useState(null);

  const obtenerAccion = useCallback(async (respuestasActuales) => {
    const inicioCarga = Date.now();

    setEstado(GAME_STATES.LOADING);
    setError(null);

    try {
      // La petición comienza inmediatamente; solo se limita el cambio visual
      // para evitar que la pose de análisis aparezca como un parpadeo.
      const accion = await solicitarSiguienteAccion(respuestasActuales);
      await mantenerCargaVisible(inicioCarga);

      setAccionActual(accion);

      if (accion.tipo === 'preguntar') {
        setEstado(GAME_STATES.QUESTION);
      } else if (accion.tipo === 'adivinar') {
        setEstado(GAME_STATES.GUESS);
      } else {
        setEstado(GAME_STATES.FINISHED);
      }
    } catch (exception) {
      await mantenerCargaVisible(inicioCarga);

      setAccionActual(null);
      setError(exception instanceof Error ? exception.message : 'No fue posible contactar con el motor.');
      setEstado(GAME_STATES.ERROR);
    }
  }, []);

  const iniciarPartida = useCallback(() => {
    setRespuestas([]);
    setAccionActual(null);
    obtenerAccion([]);
  }, [obtenerAccion]);

  const responder = useCallback((clave, valor) => {
    const nuevasRespuestas = [...respuestas, { clave, valor }];
    setRespuestas(nuevasRespuestas);
    obtenerAccion(nuevasRespuestas);
  }, [respuestas, obtenerAccion]);

  const reiniciar = useCallback(() => {
    setEstado(GAME_STATES.IDLE);
    setRespuestas([]);
    setAccionActual(null);
    setError(null);
  }, []);

  return {
    estado,
    respuestas,
    accionActual,
    error,
    iniciarPartida,
    responder,
    reiniciar,
  };
}
