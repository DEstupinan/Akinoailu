namespace Akinoailu.Domain.Entities;

public class Atributo
{
    public int Id { get; set; }
    public required string Clave { get; set; }
    public required string TextoPregunta { get; set; }

    public ICollection<PersonajeAtributo> Personajes { get; set; } = new List<PersonajeAtributo>();
}
