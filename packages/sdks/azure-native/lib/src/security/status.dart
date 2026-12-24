import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the port
enum Status(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  revoked("Revoked"),
  initiated("Initiated");

  static Status fromValue(String value) => switch (value) {
    "Revoked" => .revoked,
    "Initiated" => .initiated,
    _ => throw ArgumentError('Unknown Status value: $value'),
  };
}
