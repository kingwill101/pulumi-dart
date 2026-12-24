import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of key signature.
enum UefiKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sha256("sha256"),
  x509("x509");

  static UefiKeyType fromValue(String value) => switch (value) {
    "sha256" => .sha256,
    "x509" => .x509,
    _ => throw ArgumentError('Unknown UefiKeyType value: $value'),
  };
}
