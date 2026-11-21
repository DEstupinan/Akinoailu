using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;
using DotNetEnv;
namespace Akinoailu.Data.Persistence;

public sealed class AkinoailuDbContextFactory : IDesignTimeDbContextFactory<AkinoailuDbContext>
{
    public AkinoailuDbContext CreateDbContext(string[] args)
    {
        Env.Load("../../.env");
         var connectionString = Environment.GetEnvironmentVariable("POSTGRES_CONNECTION")
                               ?? $"Host={Environment.GetEnvironmentVariable("DB_HOST")};Port={Environment.GetEnvironmentVariable("DB_PORT")};Database={Environment.GetEnvironmentVariable("DB_NAME")};Username={Environment.GetEnvironmentVariable("DB_USER")};Password={Environment.GetEnvironmentVariable("DB_PASSWORD")}";
        
        var optionsBuilder = new DbContextOptionsBuilder<AkinoailuDbContext>();
        optionsBuilder.UseNpgsql(connectionString);
        
        return new AkinoailuDbContext(optionsBuilder.Options);
    }
}