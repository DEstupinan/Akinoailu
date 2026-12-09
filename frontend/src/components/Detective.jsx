
import { GAME_STATES } from '../constants/game';
import pensando from '../assets/detective/akinoailu-pensando.webp';
import preguntando from '../assets/detective/akinoailu-preguntando.webp';
import adivinando from '../assets/detective/akinoailu-adivinando.webp';
import error from '../assets/detective/akinoailu-error.webp';
import final from '../assets/detective/akinoailu-final.webp';
import menuDetective from '../assets/detective/menu-detective.webp';
const POSES = {
    [GAME_STATES.IDLE]: {
        imagen: menuDetective,
        descripcion: 'Akinoailu espera el comienzo de la investigación',
    },

    [GAME_STATES.LOADING]: {
        imagen: pensando,
        descripcion: 'Akinoailu analiza las respuestas',
    },

    [GAME_STATES.QUESTION]: {
        imagen: preguntando,
        descripcion: 'Akinoailu formula una pregunta',
    },

    [GAME_STATES.GUESS]: {
        imagen: adivinando,
        descripcion: 'Akinoailu presenta su deducción',
    },

    [GAME_STATES.ERROR]: {
        imagen: error,
        descripcion: 'Akinoailu ha encontrado un inconveniente',
    },

    [GAME_STATES.FINISHED]: {
        imagen: final,
        descripcion: 'Akinoailu termina la investigación',
    },
};

export function Detective({ estado }) {
    const pose = POSES[estado] ?? POSES[GAME_STATES.IDLE];

    return (
        <figure
            key={estado}
            className={`detective detective--${estado}`}
        >
            <img
                className="detective__image"
                src={pose.imagen}
                alt={pose.descripcion}
            />
        </figure>
    );
}
