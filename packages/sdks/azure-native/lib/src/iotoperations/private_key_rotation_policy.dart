import 'package:pulumi/pulumi.dart' as pulumi;

/// cert-manager private key rotationPolicy.
enum PrivateKeyRotationPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  always("Always"),
  never_("Never");

  static PrivateKeyRotationPolicy fromValue(String value) => switch (value) {
    "Always" => .always,
    "Never" => .never_,
    _ => throw ArgumentError('Unknown PrivateKeyRotationPolicy value: $value'),
  };
}
