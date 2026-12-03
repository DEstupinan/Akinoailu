import { ActionCard } from '../components/ActionCard';
import { GuessPanel } from '../components/GuessPanel';
import { QuestionPanel } from '../components/QuestionPanel';
import { GAME_STATES } from '../constants/game';

export function GamePage({
  estado,
  accionActual,
  error,
  respuestas,
  iniciarPartida,
  responder,
  reiniciar,
}) {
  return (
    <main className="game-shell">
      <header className="brand">
        <span className="brand-mark">A</span>
        <div>
          <p>Motor declarativo</p>
          <h1>Akinoailu</h1>
        </div>
      </header>

      <ActionCard>
        {estado === GAME_STATES.IDLE && (
          <>
            <p className="eyebrow">Nueva partida</p>
            <h2>Piensa en un personaje</h2>
            <p className="helper-text">
              Responderé con preguntas basadas en el conocimiento almacenado en PostgreSQL.
            </p>
            <button className="primary-button" onClick={iniciarPartida}>
              Empezar
            </button>
          </>
        )}

        {estado === GAME_STATES.LOADING && (
          <>
            <span className="loader" aria-hidden="true" />
            <h2>Pensando...</h2>
          </>
        )}

        {estado === GAME_STATES.QUESTION && accionActual && (
          <QuestionPanel
            atributo={accionActual.atributo}
            onAnswer={(valor) => responder(accionActual.atributo, valor)}
          />
        )}

        {estado === GAME_STATES.GUESS && accionActual && (
          <GuessPanel
            personaje={accionActual.nombre}
            onWin={reiniciar}
            onLose={reiniciar}
            onRestart={reiniciar}
          />
        )}

        {estado === GAME_STATES.FINISHED && (
          <>
            <p className="eyebrow">Fin de partida</p>
            <h2>No quedó un personaje inequívoco</h2>
            <button className="primary-button" onClick={reiniciar}>Nueva partida</button>
          </>
        )}

        {estado === GAME_STATES.ERROR && (
          <>
            <p className="eyebrow">Error de conexión</p>
            <h2>No pude consultar el motor</h2>
            <p className="error-text">{error}</p>
            <button className="primary-button" onClick={reiniciar}>Volver</button>
          </>
        )}
      </ActionCard>

      {respuestas.length > 0 && (
        <p className="answer-count">{respuestas.length} respuesta{respuestas.length === 1 ? '' : 's'} registrada{respuestas.length === 1 ? '' : 's'}</p>
      )}
    </main>
  );
}
