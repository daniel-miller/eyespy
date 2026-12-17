Write-Host "Cleaning..."
Remove-Item ..\src\EyeSpy\bin -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item ..\src\EyeSpy\obj -Recurse -Force -ErrorAction SilentlyContinue
dotnet clean ..\src\EyeSpy\EyeSpy.csproj

Write-Host "Restoring..."
dotnet restore ..\src\EyeSpy\EyeSpy.csproj

Write-Host "Building..."
dotnet build ..\src\EyeSpy\EyeSpy.csproj -c Debug -v:n

Write-Host "Packing..."
dotnet pack ..\src\EyeSpy\EyeSpy.csproj -c Release -o ../dist

Write-Host "Clearing local NuGet cache..."
dotnet nuget locals all --clear