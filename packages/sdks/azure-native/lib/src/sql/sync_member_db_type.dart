import 'package:pulumi/pulumi.dart' as pulumi;

/// Database type of the sync member.
enum SyncMemberDbType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureSqlDatabase("AzureSqlDatabase"),
  valueSqlServerDatabase("SqlServerDatabase");

  static SyncMemberDbType fromValue(String value) => switch (value) {
    "AzureSqlDatabase" => .valueAzureSqlDatabase,
    "SqlServerDatabase" => .valueSqlServerDatabase,
    _ => throw ArgumentError('Unknown SyncMemberDbType value: $value'),
  };
}
