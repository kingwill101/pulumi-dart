import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of replication this instance uses. This can be either `ASYNCHRONOUS` or `SYNCHRONOUS`. (Deprecated) This property was only applicable to First Generation instances.
enum SettingsReplicationTypeSqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlReplicationTypeUnspecified("SQL_REPLICATION_TYPE_UNSPECIFIED"),
  synchronous("SYNCHRONOUS"),
  asynchronous("ASYNCHRONOUS");

  static SettingsReplicationTypeSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_REPLICATION_TYPE_UNSPECIFIED" => .sqlReplicationTypeUnspecified,
        "SYNCHRONOUS" => .synchronous,
        "ASYNCHRONOUS" => .asynchronous,
        _ => throw ArgumentError(
          'Unknown SettingsReplicationTypeSqladminV1beta4 value: $value',
        ),
      };
}
