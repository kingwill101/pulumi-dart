import 'package:pulumi/pulumi.dart' as pulumi;

/// If this field is set on a snapshot and createOption is CopyStart, the snapshot will be copied at a quicker speed.
enum ProvisionedBandwidthCopyOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  enhanced("Enhanced");

  static ProvisionedBandwidthCopyOption fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "Enhanced" => .enhanced,
        _ => throw ArgumentError(
          'Unknown ProvisionedBandwidthCopyOption value: $value',
        ),
      };
}
