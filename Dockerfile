FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS base
WORKDIR /app
EXPOSE 80

FROM mcr.microsoft.com/dotnet/sdk:9.0 as build
WORKDIR src
COPY ["TestApp.csproj", "TestApp/"]
RUN dotnet restore "TestApp/TestApp.csproj"
COPY . ./TestApp
WORKDIR /src/TestApp
RUN dotnet build "TestApp.csproj" -c release -o /app/build

FROM build as publish
RUN dotnet publish TestApp.csproj -c release -o /app/publish

FROM base as final
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "TestApp.dll"]