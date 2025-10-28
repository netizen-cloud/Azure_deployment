FROM mcr.microsoft.com/dotnet/sdk:8.0.412 as build-env
WORKDIR /app
EXPOSE 80
EXPOSE 443
COPY *.csproj ./
RUN dotnet restore 
COPY . ./
RUN dotnet publish -c release -o out 

FROM mcr.microsoft.com/dotnet/sdk:8.0.412
WORKDIR /app
COPY --from=build-env /app/out .
ENTRYPOINT ["dotnet", "Deployment.dll"]

