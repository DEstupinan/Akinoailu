import { useState, useEffect } from 'react';

export function useAkinoailu() {
    const [session, setSession] = useState(null);
    const [estado, setEstado] = useState('iniciando'); // 'iniciando', 'listo', 'preguntando', 'adivinando'
    const [preguntaActual, setPreguntaActual] = useState(null);
    const [candidatoAdivinado, setCandidatoAdivinado] = useState(null);

    // 1. INICIALIZACIÓN
    useEffect(() => {
        const iniciarMotor = async () => {
            if (!window.pl) return;
            const s = window.pl.create(100000);

            try {
                await s.promiseConsult('/prolog/conocimiento.pl');
                await s.promiseConsult('/prolog/inferencia.pl');
                await s.promiseConsult('/prolog/aprendizaje.pl');
                setSession(s);
                setEstado('listo');
            } catch (e) {
                console.error("Error cargando Prolog:", e);
            }
        };
        iniciarMotor();
    }, []);

    // 2. INICIAR PARTIDA
    const iniciarPartida = async () => {
        if (!session) return;
        await session.promiseQuery("iniciar_juego.");
        await session.promiseAnswer();
        setCandidatoAdivinado(null);
        pedirSiguientePregunta();
    };

    // 3. PEDIR PREGUNTA O ADIVINAR
    const pedirSiguientePregunta = async () => {
        if (!session) return;

        // Primero comprobamos si ya hay un ganador
        await session.promiseQuery("juego_terminado(P).");
        try {
            const answer = await session.promiseAnswer();
            // Si tiene éxito, hay un único candidato
            const nombreLimpio = session.format_answer(answer).replace("P = ", "").replace(/['.]/g, "");
            setCandidatoAdivinado(nombreLimpio);
            setEstado('adivinando');
        } catch (error) {
            // Si falla, es porque hay más de 1 candidato. Pedimos la siguiente pregunta.
            await session.promiseQuery("siguiente_pregunta(X).");
            try {
                const answer = await session.promiseAnswer();
                const atributoLimpio = session.format_answer(answer).replace("X = ", "").replace(".", "");
                setPreguntaActual(atributoLimpio);
                setEstado('preguntando');
            } catch (e) {
                setEstado('error'); // No quedan candidatos o no hay preguntas
            }
        }
    };

    // 4. RESPONDER SÍ O NO
    const responder = async (esSi) => {
        if (!session || !preguntaActual) return;
        const hecho = esSi ? 'confirmado' : 'descartado';

        await session.promiseQuery(`assert(${hecho}(${preguntaActual})).`);
        await session.promiseAnswer();

        pedirSiguientePregunta();
    };

    // 5. APRENDER (Si falla)
    const aprender = async (nombreReal) => {
        if (!session) return;
        // Por ahora, un aprendizaje básico: añadimos el personaje con los atributos confirmados
        await session.promiseQuery(`assert(personaje('${nombreReal}', [])).`);
        await session.promiseAnswer();
        iniciarPartida();
    };

    return {
        estado,
        preguntaActual,
        candidatoAdivinado,
        iniciarPartida,
        responder,
        aprender
    };
}