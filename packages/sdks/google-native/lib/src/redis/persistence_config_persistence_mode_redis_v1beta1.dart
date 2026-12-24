import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Controls whether Persistence features are enabled. If not provided, the existing value will be used.
enum PersistenceConfigPersistenceModeRedisV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  persistenceModeUnspecified("PERSISTENCE_MODE_UNSPECIFIED"),
  disabled("DISABLED"),
  rdb("RDB");

  static PersistenceConfigPersistenceModeRedisV1beta1 fromValue(String value) =>
      switch (value) {
        "PERSISTENCE_MODE_UNSPECIFIED" => .persistenceModeUnspecified,
        "DISABLED" => .disabled,
        "RDB" => .rdb,
        _ => throw ArgumentError(
          'Unknown PersistenceConfigPersistenceModeRedisV1beta1 value: $value',
        ),
      };
}
