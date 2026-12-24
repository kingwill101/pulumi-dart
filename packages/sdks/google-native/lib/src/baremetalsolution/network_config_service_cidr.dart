import 'package:pulumi/pulumi.dart' as pulumi;

/// Service CIDR, if any.
enum NetworkConfigServiceCidr(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  serviceCidrUnspecified("SERVICE_CIDR_UNSPECIFIED"),
  disabled("DISABLED"),
  high26("HIGH_26"),
  high27("HIGH_27"),
  high28("HIGH_28");

  static NetworkConfigServiceCidr fromValue(String value) => switch (value) {
    "SERVICE_CIDR_UNSPECIFIED" => .serviceCidrUnspecified,
    "DISABLED" => .disabled,
    "HIGH_26" => .high26,
    "HIGH_27" => .high27,
    "HIGH_28" => .high28,
    _ => throw ArgumentError('Unknown NetworkConfigServiceCidr value: $value'),
  };
}
