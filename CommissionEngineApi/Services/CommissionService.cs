using CommissionApi.Data;
using Microsoft.EntityFrameworkCore;

namespace CommissionApi.Services;

public class CommissionService : ICommissionService
{
    private readonly AppDbContext _context;
    private readonly ILogger<CommissionService> _logger;

    public CommissionService(
        AppDbContext context,
        ILogger<CommissionService> logger)
    {
        _context = context;
        _logger = logger;
    }

    public async Task<decimal> CalculateCommissionAsync(
        int distributorId,
        DateTime startDate,
        DateTime endDate)
    {
        try
        {
            decimal totalCommission = 0;
            var selfSales = await _context.Sales
                .Where(x =>
                    x.DistributorId == distributorId &&
                    x.SaleDate >= startDate &&
                    x.SaleDate <= endDate)
                .SumAsync(x => (decimal?)x.Amount) ?? 0;

            totalCommission += selfSales * 0.05m;

            // Level 1
            var level1Ids = await _context.Distributors
                .Where(x => x.SponsorId == distributorId)
                .Select(x => x.Id)
                .ToListAsync();

            var level1Sales = await _context.Sales
                .Where(x =>
                    level1Ids.Contains(x.DistributorId) &&
                    x.SaleDate >= startDate &&
                    x.SaleDate <= endDate)
                .SumAsync(x => (decimal?)x.Amount) ?? 0;

            totalCommission += level1Sales * 0.03m;

            // Level 2
            var level2Ids = await _context.Distributors
                .Where(x => level1Ids.Contains(x.SponsorId!.Value))
                .Select(x => x.Id)
                .ToListAsync();

            var level2Sales = await _context.Sales
                .Where(x =>
                    level2Ids.Contains(x.DistributorId) &&
                    x.SaleDate >= startDate &&
                    x.SaleDate <= endDate)
                .SumAsync(x => (decimal?)x.Amount) ?? 0;

            totalCommission += level2Sales * 0.01m;

            return totalCommission;
        }
        catch (Exception ex)
        {
            _logger.LogError(ex,
                "Error calculating commission for distributor {DistributorId}",
                distributorId);

            throw;
        }
    }
}