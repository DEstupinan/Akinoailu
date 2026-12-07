export function QuestionPanel({ pregunta, onAnswer }) {
  return (
    <>
      <p className="eyebrow">Pregunta actual</p>
      <h2>{pregunta}</h2>
      <div className="answer-actions">
        <button className="answer-button answer-button--yes" onClick={() => onAnswer('si')}>
          Sí
        </button>
        <button className="answer-button answer-button--no" onClick={() => onAnswer('no')}>
          No
        </button>
      </div>
    </>
  );
}
