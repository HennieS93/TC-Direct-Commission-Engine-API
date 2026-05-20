namespace CommissionApi.DTOs;

public class CommissionResponseDto
{
    public int DistributorId { get; set; }

    public DateTime StartDate { get; set; }

    public DateTime EndDate { get; set; }

    public decimal Commission { get; set; }
}