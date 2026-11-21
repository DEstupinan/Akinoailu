using Akinoailu.Domain.Enums;

namespace Akinoailu.Domain.Entities;

public class Partida
{
    public int Id { get; set; }
    public EstadoPartida Estado { get; set; } = EstadoPartida.Activa;
    public DateTimeOffset CreadaEn { get; set; } = DateTimeOffset.UtcNow;

    public ICollection<RespuestaPartida> Respuestas { get; set; } = new List<RespuestaPartida>();
}
