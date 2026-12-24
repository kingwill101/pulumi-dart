import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the internal format of instance databases specific to the SQL engine version.
enum ManagedInstanceDatabaseFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAlwaysUpToDate("AlwaysUpToDate"),
  valueSQLServer2022("SQLServer2022");

  static ManagedInstanceDatabaseFormat fromValue(String value) =>
      switch (value) {
        "AlwaysUpToDate" => .valueAlwaysUpToDate,
        "SQLServer2022" => .valueSQLServer2022,
        _ => throw ArgumentError(
          'Unknown ManagedInstanceDatabaseFormat value: $value',
        ),
      };
}
