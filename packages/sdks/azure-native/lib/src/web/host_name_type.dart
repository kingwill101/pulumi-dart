import 'package:pulumi/pulumi.dart' as pulumi;

/// Hostname type.
enum HostNameType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVerified("Verified"),
  valueManaged("Managed");

  static HostNameType fromValue(String value) => switch (value) {
    "Verified" => .valueVerified,
    "Managed" => .valueManaged,
    _ => throw ArgumentError('Unknown HostNameType value: $value'),
  };
}
