import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of user.
enum UserType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  user("User"),
  group("Group");

  static UserType fromValue(String value) => switch (value) {
    "User" => .user,
    "Group" => .group,
    _ => throw ArgumentError('Unknown UserType value: $value'),
  };
}
