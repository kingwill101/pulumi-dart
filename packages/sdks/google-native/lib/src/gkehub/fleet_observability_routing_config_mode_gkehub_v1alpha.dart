import 'package:pulumi/pulumi.dart' as pulumi;

/// mode configures the logs routing mode.
enum FleetObservabilityRoutingConfigModeGkehubV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  copy("COPY"),
  move("MOVE");

  static FleetObservabilityRoutingConfigModeGkehubV1alpha fromValue(
    String value,
  ) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "COPY" => .copy,
    "MOVE" => .move,
    _ => throw ArgumentError(
      'Unknown FleetObservabilityRoutingConfigModeGkehubV1alpha value: $value',
    ),
  };
}
