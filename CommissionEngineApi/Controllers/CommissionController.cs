using CommissionApi.DTOs;
using CommissionApi.Services;
using Microsoft.AspNetCore.Mvc;

namespace CommissionApi.Controllers;

[ApiController]
[Route("api/[controller]")]
public class CommissionController : ControllerBase
{
    private readonly ICommissionService _service;

    public CommissionController(ICommissionService service)
    {
        _service = service;
    }

    [HttpGet]
public async Task<IActionResult> Calculate(
    [FromQuery] int distributorId,
    [FromQuery] DateTime startDate,
    [FromQuery] DateTime endDate)
{
    if (startDate > endDate)
    {
        return BadRequest("Start date cannot be after end date.");
    }

    var commission = await _service.CalculateCommissionAsync(
        distributorId,
        startDate,
        endDate);

    var response = new CommissionResponseDto
    {
        DistributorId = distributorId,
        StartDate = startDate,
        EndDate = endDate,
        Commission = commission
    };

    return Ok(response);
}
}