FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY ["Directory.Build.props", "./"]
COPY ["shared/GamerTodo.Shared/GamerTodo.Shared.csproj", "shared/GamerTodo.Shared/"]
COPY ["src/GamerTodo.Server/GamerTodo.Server.csproj", "src/GamerTodo.Server/"]

RUN dotnet restore "src/GamerTodo.Server/GamerTodo.Server.csproj"

COPY . .
WORKDIR /src/src/GamerTodo.Server
RUN dotnet publish "GamerTodo.Server.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .

EXPOSE 8080
ENTRYPOINT ["dotnet", "GamerTodo.Server.dll"]
