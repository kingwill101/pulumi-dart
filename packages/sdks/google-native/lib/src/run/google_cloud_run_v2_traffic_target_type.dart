import 'package:pulumi/pulumi.dart' as pulumi;

/// The allocation type for this traffic target.
enum GoogleCloudRunV2TrafficTargetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  trafficTargetAllocationTypeUnspecified(
    "TRAFFIC_TARGET_ALLOCATION_TYPE_UNSPECIFIED",
  ),
  trafficTargetAllocationTypeLatest("TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST"),
  trafficTargetAllocationTypeRevision(
    "TRAFFIC_TARGET_ALLOCATION_TYPE_REVISION",
  );

  static GoogleCloudRunV2TrafficTargetType fromValue(String value) =>
      switch (value) {
        "TRAFFIC_TARGET_ALLOCATION_TYPE_UNSPECIFIED" =>
          .trafficTargetAllocationTypeUnspecified,
        "TRAFFIC_TARGET_ALLOCATION_TYPE_LATEST" =>
          .trafficTargetAllocationTypeLatest,
        "TRAFFIC_TARGET_ALLOCATION_TYPE_REVISION" =>
          .trafficTargetAllocationTypeRevision,
        _ => throw ArgumentError(
          'Unknown GoogleCloudRunV2TrafficTargetType value: $value',
        ),
      };
}
