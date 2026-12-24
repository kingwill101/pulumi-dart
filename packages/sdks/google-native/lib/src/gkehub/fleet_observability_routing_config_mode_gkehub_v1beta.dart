import 'package:pulumi/pulumi.dart' as pulumi;

/// mode configures the logs routing mode.
enum FleetObservabilityRoutingConfigModeGkehubV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  copy("COPY"),
  move("MOVE");

  static FleetObservabilityRoutingConfigModeGkehubV1beta fromValue(
    String value,
  ) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "COPY" => .copy,
    "MOVE" => .move,
    _ => throw ArgumentError(
      'Unknown FleetObservabilityRoutingConfigModeGkehubV1beta value: $value',
    ),
  };
}
