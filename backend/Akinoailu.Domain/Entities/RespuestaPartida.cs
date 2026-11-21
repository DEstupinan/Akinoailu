using Akinoailu.Domain.Enums;

namespace Akinoailu.Domain.Entities;

public class RespuestaPartida
{
    public int PartidaId { get; set; }
    public Partida Partida { get; set; } = null!;

    public int AtributoId { get; set; }
    public Atributo Atributo { get; set; } = null!;

    public TipoRespuesta Tipo { get; set; }
}
