import { useAkinoailu } from './hooks/useAkinoailu';

function App() {
    const {
        estado,
        preguntaActual,
        candidatoAdivinado,
        iniciarPartida,
        responder,
        aprender
    } = useAkinoailu();

    if (estado === 'iniciando') {
        return <h2 style={{ textAlign: 'center', marginTop: '50px' }}>Cargando el cerebro de Akinoailu... 🧠</h2>;
    }

    if (estado === 'listo') {
        return (
            <div style={{ textAlign: 'center', marginTop: '50px' }}>
                <h1>Akinoailu 🧠</h1>
                <p>Piensa en un personaje y trataré de adivinarlo.</p>
                <button onClick={iniciarPartida} style={{ padding: '10px 20px', fontSize: '18px', cursor: 'pointer' }}>
                    ¡Jugar!
                </button>
            </div>
        );
    }

    if (estado === 'preguntando') {
        return (
            <div style={{ textAlign: 'center', marginTop: '50px' }}>
                <h2>¿Tu personaje es {preguntaActual}?</h2>
                <div style={{ display: 'flex', gap: '20px', justifyContent: 'center', marginTop: '20px' }}>
                    <button onClick={() => responder(true)} style={{ padding: '10px 30px', background: '#4CAF50', color: 'white', border: 'none', borderRadius: '5px', cursor: 'pointer' }}>Sí</button>
                    <button onClick={() => responder(false)} style={{ padding: '10px 30px', background: '#f44336', color: 'white', border: 'none', borderRadius: '5px', cursor: 'pointer' }}>No</button>
                </div>
            </div>
        );
    }

    if (estado === 'adivinando') {
        return (
            <div style={{ textAlign: 'center', marginTop: '50px' }}>
                <h2>¡Creo que sé quién es!</h2>
                <h1 style={{ fontSize: '48px' }}>{candidatoAdivinado}</h1>
                <div style={{ display: 'flex', gap: '20px', justifyContent: 'center', marginTop: '20px' }}>
                    <button onClick={() => alert('¡Gané!')} style={{ padding: '10px 30px', background: '#4CAF50', color: 'white', border: 'none', borderRadius: '5px', cursor: 'pointer' }}>¡Acertaste!</button>
                    <button
                        onClick={() => {
                            const nombre = prompt("¿En quién pensabas?");
                            if (nombre) aprender(nombre);
                        }}
                        style={{ padding: '10px 30px', background: '#f44336', color: 'white', border: 'none', borderRadius: '5px', cursor: 'pointer' }}
                    >
                        Fallaste
                    </button>
                </div>
            </div>
        );
    }

    return <h2 style={{ textAlign: 'center', marginTop: '50px' }}>Algo salió mal...</h2>;
}

export default App;