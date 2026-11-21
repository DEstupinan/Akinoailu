using Akinoailu.Domain.Entities;
using Microsoft.EntityFrameworkCore;

namespace Akinoailu.Data.Persistence;

public sealed class AkinoailuDbContext : DbContext
{
    public AkinoailuDbContext(DbContextOptions<AkinoailuDbContext> options) : base(options) { }

    public DbSet<Personaje> Personajes { get; set; }
    public DbSet<Atributo> Atributos { get; set; }
    public DbSet<PersonajeAtributo> PersonajeAtributos { get; set; }
    public DbSet<Partida> Partidas { get; set; }
    public DbSet<RespuestaPartida> RespuestasPartida { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Personaje>(entity =>
        {
            entity.ToTable("personajes");
            entity.HasKey(x => x.Id);
            entity.Property(x => x.Nombre).HasMaxLength(250).IsRequired();
            entity.HasIndex(x => x.Nombre);
        });

        modelBuilder.Entity<Atributo>(entity =>
        {
            entity.ToTable("atributos");
            entity.HasKey(x => x.Id);
            entity.Property(x => x.Clave).HasMaxLength(100).IsRequired();
            entity.Property(x => x.TextoPregunta).HasMaxLength(300).IsRequired();
            entity.HasIndex(x => x.Clave).IsUnique();
        });

        modelBuilder.Entity<PersonajeAtributo>(entity =>
        {
            entity.ToTable("personaje_atributo");
            entity.HasKey(x => new { x.PersonajeId, x.AtributoId });

            entity.HasOne(x => x.Personaje)
                  .WithMany(x => x.Atributos)
                  .HasForeignKey(x => x.PersonajeId)
                  .OnDelete(DeleteBehavior.Cascade);

            entity.HasOne(x => x.Atributo)
                  .WithMany(x => x.Personajes)
                  .HasForeignKey(x => x.AtributoId)
                  .OnDelete(DeleteBehavior.Cascade);
            entity.HasIndex(x => x.AtributoId);
        });

        modelBuilder.Entity<Partida>(entity =>
        {
            entity.ToTable("partidas");
            entity.HasKey(x => x.Id);
        });

        modelBuilder.Entity<RespuestaPartida>(entity =>
        {
            entity.HasKey(x => new { x.PartidaId, x.AtributoId });
            entity.ToTable("respuestas_partida");
            entity.HasOne(x => x.Partida)
                  .WithMany(x => x.Respuestas)
                  .HasForeignKey(x => x.PartidaId)
                  .OnDelete(DeleteBehavior.Cascade);

            entity.HasOne(x => x.Atributo)
                  .WithMany()
                  .HasForeignKey(x => x.AtributoId)
                  .OnDelete(DeleteBehavior.Restrict);
        });
    }
}
