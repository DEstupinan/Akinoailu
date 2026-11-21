namespace Akinoailu.Domain.Entities;

public class PersonajeAtributo
{
    public int PersonajeId { get; set; }
    public Personaje Personaje { get; set; } = null!;

    public int AtributoId { get; set; }
    public Atributo Atributo { get; set; } = null!;
}
