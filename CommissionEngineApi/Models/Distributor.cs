namespace CommissionApi.Models;

public class Distributor
{
    public int Id { get; set; }

    public string Name { get; set; } = string.Empty;

    public int? SponsorId { get; set; }

    public Distributor? Sponsor { get; set; }

    public ICollection<Distributor> Downlines { get; set; }
        = new List<Distributor>();
}