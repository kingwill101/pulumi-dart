import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode is the configuration for how to expose metadata to workloads running on the node pool.
enum WorkloadMetadataConfigMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  gceMetadata("GCE_METADATA"),
  gkeMetadata("GKE_METADATA");

  static WorkloadMetadataConfigMode fromValue(String value) => switch (value) {
    "MODE_UNSPECIFIED" => .modeUnspecified,
    "GCE_METADATA" => .gceMetadata,
    "GKE_METADATA" => .gkeMetadata,
    _ => throw ArgumentError(
      'Unknown WorkloadMetadataConfigMode value: $value',
    ),
  };
}
