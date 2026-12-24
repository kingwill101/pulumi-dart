import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of resetting the token.
enum RegistrationTokenOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDelete("Delete"),
  valueNone("None"),
  valueUpdate("Update");

  static RegistrationTokenOperation fromValue(String value) => switch (value) {
    "Delete" => .valueDelete,
    "None" => .valueNone,
    "Update" => .valueUpdate,
    _ => throw ArgumentError(
      'Unknown RegistrationTokenOperation value: $value',
    ),
  };
}
