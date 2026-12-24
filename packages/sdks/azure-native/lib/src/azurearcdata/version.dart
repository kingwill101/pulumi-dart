import 'package:pulumi/pulumi.dart' as pulumi;

/// The SQL Server version the license covers.
enum Version(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSQLServer2012("SQL Server 2012"),
  valueSQLServer2014("SQL Server 2014");

  static Version fromValue(String value) => switch (value) {
    "SQL Server 2012" => .valueSQLServer2012,
    "SQL Server 2014" => .valueSQLServer2014,
    _ => throw ArgumentError('Unknown Version value: $value'),
  };
}
