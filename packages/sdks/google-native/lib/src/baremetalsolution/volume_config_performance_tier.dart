import 'package:pulumi/pulumi.dart' as pulumi;

/// Performance tier of the Volume. Default is SHARED.
enum VolumeConfigPerformanceTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  volumePerformanceTierUnspecified("VOLUME_PERFORMANCE_TIER_UNSPECIFIED"),
  volumePerformanceTierShared("VOLUME_PERFORMANCE_TIER_SHARED"),
  volumePerformanceTierAssigned("VOLUME_PERFORMANCE_TIER_ASSIGNED"),
  volumePerformanceTierHt("VOLUME_PERFORMANCE_TIER_HT");

  static VolumeConfigPerformanceTier fromValue(String value) => switch (value) {
    "VOLUME_PERFORMANCE_TIER_UNSPECIFIED" => .volumePerformanceTierUnspecified,
    "VOLUME_PERFORMANCE_TIER_SHARED" => .volumePerformanceTierShared,
    "VOLUME_PERFORMANCE_TIER_ASSIGNED" => .volumePerformanceTierAssigned,
    "VOLUME_PERFORMANCE_TIER_HT" => .volumePerformanceTierHt,
    _ => throw ArgumentError(
      'Unknown VolumeConfigPerformanceTier value: $value',
    ),
  };
}
