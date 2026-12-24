import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the user.
enum UserType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueShare("Share"),
  valueLocalManagement("LocalManagement"),
  valueARM("ARM");

  static UserType fromValue(String value) => switch (value) {
    "Share" => .valueShare,
    "LocalManagement" => .valueLocalManagement,
    "ARM" => .valueARM,
    _ => throw ArgumentError('Unknown UserType value: $value'),
  };
}
