using System.Data;
using System.Data.Common;
using System.Diagnostics.CodeAnalysis;
using Microsoft.Data.SqlClient;

namespace DotNetFence.SemanticKernel.Demo;

// Offline database stand-in. It returns example rows only for this demo query.
public sealed class DemoDatabase : DbConnection
{
    [AllowNull]
    public override string ConnectionString { get; set; } = string.Empty;
    public override string Database => "Demo";
    public override string DataSource => "Demo";
    public override string ServerVersion => "1";
    public override ConnectionState State => ConnectionState.Open;
    public override void Open() { }
    public override void Close() { }
    public override void ChangeDatabase(string databaseName) => throw new NotSupportedException();
    protected override DbTransaction BeginDbTransaction(IsolationLevel isolationLevel) => throw new NotSupportedException();
    protected override DbCommand CreateDbCommand() => new DemoCommand(this);
}

internal sealed class DemoCommand(DemoDatabase connection) : DbCommand
{
    private readonly SqlCommand parameters = new();

    [AllowNull]
    public override string CommandText { get; set; } = string.Empty;
    public override int CommandTimeout { get; set; }
    public override CommandType CommandType { get; set; }
    public override bool DesignTimeVisible { get; set; }
    public override UpdateRowSource UpdatedRowSource { get; set; }
    protected override DbConnection? DbConnection { get; set; } = connection;
    protected override DbParameterCollection DbParameterCollection => parameters.Parameters;
    protected override DbTransaction? DbTransaction { get; set; }
    public override void Cancel() { }
    public override void Prepare() { }
    public override int ExecuteNonQuery() => throw new NotSupportedException();
    public override object? ExecuteScalar() => throw new NotSupportedException();
    protected override DbParameter CreateDbParameter() => new SqlParameter();

    protected override DbDataReader ExecuteDbDataReader(CommandBehavior behavior)
    {
        if (CommandText != "SELECT OrderID FROM Orders WHERE CustomerID = 42")
            throw new InvalidOperationException("The simulated database only supports the demo query.");

        var orders = new DataTable();
        orders.Columns.Add("OrderID", typeof(int));
        orders.Rows.Add(1001);
        orders.Rows.Add(1002);
        return orders.CreateDataReader();
    }

    protected override void Dispose(bool disposing)
    {
        if (disposing) parameters.Dispose();
        base.Dispose(disposing);
    }
}
