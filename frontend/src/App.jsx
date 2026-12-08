import { useAkinoailu } from './hooks/useAkinoailu';
import { GamePage } from './pages/GamePage';

function App() {
  const juego = useAkinoailu();

  return <GamePage {...juego} />;
}

export default App;