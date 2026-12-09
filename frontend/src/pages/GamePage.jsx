import { BrandHeader } from '../components/BrandHeader';
import { Detective } from '../components/Detective';
import { GameAtmosphere } from '../components/GameAtmosphere';
import { GameStateContent } from '../components/GameStateContent';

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
      <GameAtmosphere />
      <BrandHeader />

      <section className="game-stage">
        <Detective estado={estado} />

        <GameStateContent
          estado={estado}
          accionActual={accionActual}
          error={error}
          iniciarPartida={iniciarPartida}
          responder={responder}
          reiniciar={reiniciar}
        />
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
