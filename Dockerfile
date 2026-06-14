# Etapa 1: Construcción
FROM mcr.microsoft.com/dotnet/sdk:8.0-alpine AS build
WORKDIR /src
COPY ["MVC-App.csproj", "./"]
RUN dotnet restore "MVC-App.csproj"
COPY . .
RUN dotnet build "MVC-App.csproj" -c Release -o /app/build

# Etapa 2: Publicación
FROM build AS publish
RUN dotnet publish "MVC-App.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Etapa 3: Imagen Final Ligera
FROM mcr.microsoft.com/dotnet/aspnet:8.0-alpine AS final
WORKDIR /app
EXPOSE 8080
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "MVC-App.dll"]