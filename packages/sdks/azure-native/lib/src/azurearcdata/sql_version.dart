import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server version.
enum SqlVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSQLServer2012("SQL Server 2012"),
  valueSQLServer2014("SQL Server 2014"),
  valueSQLServer2016("SQL Server 2016"),
  valueSQLServer2017("SQL Server 2017"),
  valueSQLServer2019("SQL Server 2019"),
  valueSQLServer2022("SQL Server 2022"),
  valueUnknown("Unknown");

  static SqlVersion fromValue(String value) => switch (value) {
    "SQL Server 2012" => .valueSQLServer2012,
    "SQL Server 2014" => .valueSQLServer2014,
    "SQL Server 2016" => .valueSQLServer2016,
    "SQL Server 2017" => .valueSQLServer2017,
    "SQL Server 2019" => .valueSQLServer2019,
    "SQL Server 2022" => .valueSQLServer2022,
    "Unknown" => .valueUnknown,
    _ => throw ArgumentError('Unknown SqlVersion value: $value'),
  };
}
