import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether this Access Point allows access from the public Internet. If VpcConfiguration is specified for this Access Point, then NetworkOrigin is VPC, and the Access Point doesn't allow access from the public Internet. Otherwise, NetworkOrigin is Internet, and the Access Point allows access from the public Internet, subject to the Access Point and bucket access policies.
enum NetworkOrigin(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  internet("Internet"),
  vPC("VPC");

  static NetworkOrigin fromValue(String value) => switch (value) {
    "Internet" => .internet,
    "VPC" => .vPC,
    _ => throw ArgumentError('Unknown NetworkOrigin value: $value'),
  };
}
