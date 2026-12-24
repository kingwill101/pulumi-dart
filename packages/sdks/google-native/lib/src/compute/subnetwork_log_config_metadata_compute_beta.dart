import 'package:pulumi/pulumi.dart' as pulumi;

/// Can only be specified if VPC flow logs for this subnetwork is enabled. Configures whether all, none or a subset of metadata fields should be added to the reported VPC flow logs. Default is EXCLUDE_ALL_METADATA.
enum SubnetworkLogConfigMetadataComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  customMetadata("CUSTOM_METADATA"),
  excludeAllMetadata("EXCLUDE_ALL_METADATA"),
  includeAllMetadata("INCLUDE_ALL_METADATA");

  static SubnetworkLogConfigMetadataComputeBeta fromValue(String value) =>
      switch (value) {
        "CUSTOM_METADATA" => .customMetadata,
        "EXCLUDE_ALL_METADATA" => .excludeAllMetadata,
        "INCLUDE_ALL_METADATA" => .includeAllMetadata,
        _ => throw ArgumentError(
          'Unknown SubnetworkLogConfigMetadataComputeBeta value: $value',
        ),
      };
}
