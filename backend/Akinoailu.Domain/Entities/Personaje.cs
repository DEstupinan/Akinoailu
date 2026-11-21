namespace Akinoailu.Domain.Entities;

public class Personaje
{
    public int Id { get; set; }
    public required string Nombre { get; set; }

    public ICollection<PersonajeAtributo> Atributos { get; set; } = new List<PersonajeAtributo>();
}
