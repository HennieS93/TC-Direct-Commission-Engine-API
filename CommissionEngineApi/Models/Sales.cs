namespace CommissionApi.Models;

public class Sales
{
    public int Id { get; set; }

    public int DistributorId { get; set; }

    public decimal Amount { get; set; }

    public DateTime SaleDate { get; set; }

    public Distributor Distributor { get; set; }
}