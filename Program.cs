using Microsoft.EntityFrameworkCore;
using Registration_api.Models;
using Registration_api.Services;

var builder = WebApplication.CreateBuilder(args);

// Logging (console)
builder.Logging.ClearProviders();
builder.Logging.AddConsole();

// Add services to the container.
builder.Services.AddControllers();

// Register DbContext (reads DefaultConnection from appsettings.json)
builder.Services.AddDbContext<RegisterApiContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("DefaultConnection"),
        sqlOptions => sqlOptions.EnableRetryOnFailure()));

// Register Admin service (optional, implemented below)
builder.Services.AddScoped<IAdminService, AdminService>();

// Swagger (useful for testing)
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

var app = builder.Build();

if (app.Environment.IsDevelopment())
{
    app.UseDeveloperExceptionPage();
    app.UseSwagger();
    app.UseSwaggerUI();
}

app.UseHttpsRedirection();
app.UseAuthorization();
app.MapControllers();
app.Run();
