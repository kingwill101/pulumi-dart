import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Controls whether Persistence features are enabled. If not provided, the existing value will be used.
enum PersistenceConfigPersistenceMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  persistenceModeUnspecified("PERSISTENCE_MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  rdb("RDB");

  static PersistenceConfigPersistenceMode fromValue(String value) =>
      switch (value) {
        "PERSISTENCE_MODE_UNSPECIFIED" => .persistenceModeUnspecified,
        "DISABLED" => .disabled,
        "RDB" => .rdb,
        _ => throw ArgumentError(
          'Unknown PersistenceConfigPersistenceMode value: $value',
        ),
      };
}
