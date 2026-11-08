import { useEffect, useState } from 'react';

function App() {
    const [estado, setEstado] = useState('Cargando motor Prolog...');

    useEffect(() => {
        let isMounted = true;

        if (!window.pl) {
            if (isMounted) setEstado('Error: Tau Prolog no está cargado.');
            return;
        }

        const session = window.pl.create(100000);

        session.consult('/prolog/conocimiento.pl', {
            success: () => {
                const query = "personaje(X, Atributos), member(cientifico, Atributos).";
                session.query(query);

                session.answer({
                    success: (answer) => {
                        if (isMounted) setEstado(`✅ Prolog conectado. Encontró a: ${session.format_answer(answer)}`);
                    },
                    fail: () => {
                        if (isMounted) setEstado('⚠️ Prolog cargó, pero no encontró resultados.');
                    },
                    error: (err) => {
                        if (isMounted) setEstado(`❌ Error en consulta: ${err}`);
                    }
                });
            },
            error: (err) => {
                if (isMounted) setEstado(`❌ Error al cargar conocimiento.pl: ${err}`);
            }
        });

        return () => { isMounted = false; };
    }, []);

    return (
        <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', height: '100vh', fontFamily: 'sans-serif' }}>
            <div style={{ textAlign: 'center' }}>
                <h1>Akinoailu 🧠</h1>
                <p style={{ padding: '20px', background: '#eee', borderRadius: '8px' }}>
                    {estado}
                </p>
            </div>
        </div>
    );
}

export default App;