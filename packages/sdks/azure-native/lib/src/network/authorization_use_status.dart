import 'package:pulumi/pulumi.dart' as pulumi;

/// The authorization use status.
enum AuthorizationUseStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAvailable("Available"),
  valueInUse("InUse");

  static AuthorizationUseStatus fromValue(String value) => switch (value) {
    "Available" => .valueAvailable,
    "InUse" => .valueInUse,
    _ => throw ArgumentError('Unknown AuthorizationUseStatus value: $value'),
  };
}
