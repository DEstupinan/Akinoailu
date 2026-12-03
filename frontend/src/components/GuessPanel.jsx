export function GuessPanel({ personaje, onWin, onLose, onRestart }) {
  return (
    <>
      <p className="eyebrow">Mi conclusión</p>
      <h2>Creo que estás pensando en</h2>
      <strong className="guess-name">{personaje}</strong>
      <div className="answer-actions">
        <button className="answer-button answer-button--yes" onClick={onWin}>
          Correcto
        </button>
        <button className="answer-button answer-button--no" onClick={onLose}>
          Incorrecto
        </button>
      </div>
      <button className="text-button" onClick={onRestart}>Nueva partida</button>
    </>
  );
}
