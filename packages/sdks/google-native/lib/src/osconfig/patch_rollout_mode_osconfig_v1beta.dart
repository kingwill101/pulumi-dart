import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of the patch rollout.
enum PatchRolloutModeOsconfigV1beta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  zoneByZone("ZONE_BY_ZONE"),
  concurrentZones("CONCURRENT_ZONES");

  static PatchRolloutModeOsconfigV1beta fromValue(String value) =>
      switch (value) {
        "MODE_UNSPECIFIED" => .modeUnspecified,
        "ZONE_BY_ZONE" => .zoneByZone,
        "CONCURRENT_ZONES" => .concurrentZones,
        _ => throw ArgumentError(
          'Unknown PatchRolloutModeOsconfigV1beta value: $value',
        ),
      };
}
