using CommissionApi.Models;
using Microsoft.EntityFrameworkCore;

namespace CommissionApi.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options)
        : base(options)
    {
    }

    public DbSet<Distributor> Distributors => Set<Distributor>();
    public DbSet<Sales> Sales => Set<Sales>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Distributor>()
            .HasOne(d => d.Sponsor)
            .WithMany(d => d.Downlines)
            .HasForeignKey(d => d.SponsorId)
            .OnDelete(DeleteBehavior.Restrict);
    }
}