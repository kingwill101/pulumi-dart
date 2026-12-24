import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the pool uses a Virtual Network managed by Microsoft or a customer provided network.
enum VirtualNetworkType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManaged("Managed"),
  valueUnmanaged("Unmanaged");

  static VirtualNetworkType fromValue(String value) => switch (value) {
    "Managed" => .valueManaged,
    "Unmanaged" => .valueUnmanaged,
    _ => throw ArgumentError('Unknown VirtualNetworkType value: $value'),
  };
}
