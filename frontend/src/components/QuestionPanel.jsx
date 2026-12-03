export function QuestionPanel({ atributo, onAnswer }) {
  return (
    <>
      <p className="eyebrow">Pregunta actual</p>
      <h2>¿Tiene el atributo <strong>{atributo}</strong>?</h2>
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
