# Etapa 1: compilar (con el SDK)
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
RUN dotnet new web -o app
WORKDIR /src/app
RUN dotnet publish -c Release -o /publish

# Etapa 2: ejecutar (solo el runtime)
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /publish .
USER $APP_UID
EXPOSE 8080
ENTRYPOINT ["dotnet", "app.dll"]