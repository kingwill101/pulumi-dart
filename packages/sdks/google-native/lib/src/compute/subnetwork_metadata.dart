import 'package:pulumi/pulumi.dart' as pulumi;

/// Can only be specified if VPC flow logging for this subnetwork is enabled. Configures whether metadata fields should be added to the reported VPC flow logs. Options are INCLUDE_ALL_METADATA, EXCLUDE_ALL_METADATA, and CUSTOM_METADATA. Default is EXCLUDE_ALL_METADATA.
enum SubnetworkMetadata(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  excludeAllMetadata("EXCLUDE_ALL_METADATA"),
  includeAllMetadata("INCLUDE_ALL_METADATA");

  static SubnetworkMetadata fromValue(String value) => switch (value) {
    "EXCLUDE_ALL_METADATA" => .excludeAllMetadata,
    "INCLUDE_ALL_METADATA" => .includeAllMetadata,
    _ => throw ArgumentError('Unknown SubnetworkMetadata value: $value'),
  };
}
