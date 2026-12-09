
import { ActionCard } from '../components/ActionCard';
import { Detective } from '../components/Detective';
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
          <p>El detective que piensa por ti</p>
          <h1>Akinoailu</h1>
        </div>
      </header>

      <section className="game-stage">
        <Detective estado={estado} />

        <ActionCard key={estado}>
          {estado === GAME_STATES.IDLE && (
            <>
              <p className="eyebrow">Nuevo caso</p>
              <h2>Piensa en un personaje</h2>

              <p className="helper-text">
                El detective comenzará a hacerte preguntas
                para descubrir quién tienes en mente.
              </p>

              <button
                className="primary-button"
                onClick={iniciarPartida}
              >
                Empezar partida
              </button>
            </>
          )}

          {estado === GAME_STATES.LOADING && (
            <>
              <span className="loader" aria-hidden="true" />
              <p className="eyebrow">Investigando</p>
              <h2>Analizando las pistas...</h2>
            </>
          )}

          {estado === GAME_STATES.QUESTION && accionActual && (
            <QuestionPanel
              pregunta={accionActual.pregunta}
              onAnswer={(valor) =>
                responder(accionActual.clave, valor)
              }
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
              <p className="eyebrow">Caso sin resolver</p>
              <h2>No encontré un personaje inequívoco</h2>

              <button
                className="primary-button"
                onClick={reiniciar}
              >
                Volver a investigar
              </button>
            </>
          )}

          {estado === GAME_STATES.ERROR && (
            <>
              <p className="eyebrow">Incidente inesperado</p>
              <h2>No pude consultar el motor</h2>
              <p className="error-text">{error}</p>

              <button
                className="primary-button"
                onClick={reiniciar}
              >
                Volver
              </button>
            </>
          )}
        </ActionCard>
      </section>

      {respuestas.length > 0 && (
        <p className="answer-count">
          {respuestas.length} respuesta
          {respuestas.length === 1 ? '' : 's'} registrada
          {respuestas.length === 1 ? '' : 's'}
        </p>
      )}
    </main>
  );
}
