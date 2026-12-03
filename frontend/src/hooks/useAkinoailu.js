import { useCallback, useState } from 'react';
import { solicitarSiguienteAccion } from '../services/gameService';
import { GAME_STATES } from '../constants/game';

export function useAkinoailu() {
  const [estado, setEstado] = useState(GAME_STATES.IDLE);
  const [respuestas, setRespuestas] = useState([]);
  const [accionActual, setAccionActual] = useState(null);
  const [error, setError] = useState(null);

  const obtenerAccion = useCallback(async (respuestasActuales) => {
    setEstado(GAME_STATES.LOADING);
    setError(null);

    try {
      const accion = await solicitarSiguienteAccion(respuestasActuales);
      setAccionActual(accion);

      if (accion.tipo === 'preguntar') {
        setEstado(GAME_STATES.QUESTION);
      } else if (accion.tipo === 'adivinar') {
        setEstado(GAME_STATES.GUESS);
      } else {
        setEstado(GAME_STATES.FINISHED);
      }
    } catch (exception) {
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

  const responder = useCallback((atributo, valor) => {
    const nuevasRespuestas = [...respuestas, { atributo, valor }];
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