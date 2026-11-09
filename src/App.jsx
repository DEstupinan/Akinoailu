import { useEffect, useState } from 'react';

function App() {
    const [estado, setEstado] = useState('Cargando motor Prolog...');

    useEffect(() => {
        let isMounted = true;

        const iniciarMotor = async () => {
            if (!window.pl) {
                if (isMounted) setEstado('Error: Tau Prolog no está cargado.');
                return;
            }

            const session = window.pl.create(100000);

            try {
                // 1. Cargar los archivos secuencialmente con promesas
                await session.promiseConsult('/prolog/conocimiento.pl');
                await session.promiseConsult('/prolog/inferencia.pl');
                await session.promiseConsult('/prolog/aprendizaje.pl');

                // 2. Hacer la consulta
                await session.promiseQuery("siguiente_pregunta(X).");

                // 3. Obtener la respuesta (esto SÍ devuelve una promesa)
                const answer = await session.promiseAnswer();

                if (isMounted) {
                    const resultado = session.format_answer(answer);
                    setEstado(`✅ Motor listo. La primera pregunta sugerida es: ${resultado}`);
                }
            } catch (error) {
                if (isMounted) setEstado(`❌ Error: ${error}`);
            }
        };

        iniciarMotor();

        return () => { isMounted = false; };
    }, []);

    return (
        <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', height: '100vh', fontFamily: 'sans-serif' }}>
            <div style={{ textAlign: 'center' }}>
                <h1>Akinoailu 🧠</h1>
                <p style={{ padding: '20px', background: '#eee', borderRadius: '8px', maxWidth: '600px' }}>
                    {estado}
                </p>
            </div>
        </div>
    );
}

export default App;