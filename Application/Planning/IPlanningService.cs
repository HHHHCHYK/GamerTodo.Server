using GamerTodo.Shared.Contracts.Planning;

namespace GamerTodo.Server.Application.Planning;

public interface IPlanningService
{
    Task<PlanningResponse> PlanAsync(Guid userId, PlanningRequest request, CancellationToken ct = default);
}
