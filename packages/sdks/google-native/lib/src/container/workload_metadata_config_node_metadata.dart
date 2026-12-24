import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeMetadata is the configuration for how to expose metadata to the workloads running on the node.
enum WorkloadMetadataConfigNodeMetadata(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  secure("SECURE"),
  expose("EXPOSE"),
  gkeMetadataServer("GKE_METADATA_SERVER");

  static WorkloadMetadataConfigNodeMetadata fromValue(String value) =>
      switch (value) {
        "UNSPECIFIED" => .unspecified,
        "SECURE" => .secure,
        "EXPOSE" => .expose,
        "GKE_METADATA_SERVER" => .gkeMetadataServer,
        _ => throw ArgumentError(
          'Unknown WorkloadMetadataConfigNodeMetadata value: $value',
        ),
      };
}
