import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum indicating if this item definition is owned by a specific user or is shared between all users with access to the Application Insights component.
enum ItemScope(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  shared("shared"),
  user("user");

  static ItemScope fromValue(String value) => switch (value) {
    "shared" => .shared,
    "user" => .user,
    _ => throw ArgumentError('Unknown ItemScope value: $value'),
  };
}
