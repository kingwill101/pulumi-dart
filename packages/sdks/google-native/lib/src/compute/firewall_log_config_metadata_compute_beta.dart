import 'package:pulumi/pulumi.dart' as pulumi;

/// This field can only be specified for a particular firewall rule if logging is enabled for that rule. This field denotes whether to include or exclude metadata for firewall logs.
enum FirewallLogConfigMetadataComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  excludeAllMetadata("EXCLUDE_ALL_METADATA"),
  includeAllMetadata("INCLUDE_ALL_METADATA");

  static FirewallLogConfigMetadataComputeBeta fromValue(String value) =>
      switch (value) {
        "EXCLUDE_ALL_METADATA" => .excludeAllMetadata,
        "INCLUDE_ALL_METADATA" => .includeAllMetadata,
        _ => throw ArgumentError(
          'Unknown FirewallLogConfigMetadataComputeBeta value: $value',
        ),
      };
}
