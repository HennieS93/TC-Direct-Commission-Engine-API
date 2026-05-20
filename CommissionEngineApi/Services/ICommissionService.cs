namespace CommissionApi.Services;

public interface ICommissionService
{
    Task<decimal> CalculateCommissionAsync(
        int distributorId,
        DateTime startDate,
        DateTime endDate);
}