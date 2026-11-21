using System;
using Microsoft.EntityFrameworkCore.Migrations;
using Npgsql.EntityFrameworkCore.PostgreSQL.Metadata;

#nullable disable

namespace Akinoailu.Data.Migrations
{
    /// <inheritdoc />
    public partial class InitialCreate : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.CreateTable(
                name: "atributos",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    Clave = table.Column<string>(type: "character varying(100)", maxLength: 100, nullable: false),
                    TextoPregunta = table.Column<string>(type: "character varying(300)", maxLength: 300, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_atributos", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "partidas",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    Estado = table.Column<int>(type: "integer", nullable: false),
                    CreadaEn = table.Column<DateTimeOffset>(type: "timestamp with time zone", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_partidas", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "personajes",
                columns: table => new
                {
                    Id = table.Column<int>(type: "integer", nullable: false)
                        .Annotation("Npgsql:ValueGenerationStrategy", NpgsqlValueGenerationStrategy.IdentityByDefaultColumn),
                    Nombre = table.Column<string>(type: "character varying(250)", maxLength: 250, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_personajes", x => x.Id);
                });

            migrationBuilder.CreateTable(
                name: "respuestas_partida",
                columns: table => new
                {
                    PartidaId = table.Column<int>(type: "integer", nullable: false),
                    AtributoId = table.Column<int>(type: "integer", nullable: false),
                    Tipo = table.Column<int>(type: "integer", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_respuestas_partida", x => new { x.PartidaId, x.AtributoId });
                    table.ForeignKey(
                        name: "FK_respuestas_partida_atributos_AtributoId",
                        column: x => x.AtributoId,
                        principalTable: "atributos",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Restrict);
                    table.ForeignKey(
                        name: "FK_respuestas_partida_partidas_PartidaId",
                        column: x => x.PartidaId,
                        principalTable: "partidas",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "personaje_atributo",
                columns: table => new
                {
                    PersonajeId = table.Column<int>(type: "integer", nullable: false),
                    AtributoId = table.Column<int>(type: "integer", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_personaje_atributo", x => new { x.PersonajeId, x.AtributoId });
                    table.ForeignKey(
                        name: "FK_personaje_atributo_atributos_AtributoId",
                        column: x => x.AtributoId,
                        principalTable: "atributos",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_personaje_atributo_personajes_PersonajeId",
                        column: x => x.PersonajeId,
                        principalTable: "personajes",
                        principalColumn: "Id",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateIndex(
                name: "IX_atributos_Clave",
                table: "atributos",
                column: "Clave",
                unique: true);

            migrationBuilder.CreateIndex(
                name: "IX_personaje_atributo_AtributoId",
                table: "personaje_atributo",
                column: "AtributoId");

            migrationBuilder.CreateIndex(
                name: "IX_personajes_Nombre",
                table: "personajes",
                column: "Nombre");

            migrationBuilder.CreateIndex(
                name: "IX_respuestas_partida_AtributoId",
                table: "respuestas_partida",
                column: "AtributoId");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "personaje_atributo");

            migrationBuilder.DropTable(
                name: "respuestas_partida");

            migrationBuilder.DropTable(
                name: "personajes");

            migrationBuilder.DropTable(
                name: "atributos");

            migrationBuilder.DropTable(
                name: "partidas");
        }
    }
}
