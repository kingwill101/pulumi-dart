import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum indicating if this favorite definition is owned by a specific user or is shared between all users with access to the Application Insights component.
enum FavoriteType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  shared("shared"),
  user("user");

  static FavoriteType fromValue(String value) => switch (value) {
    "shared" => .shared,
    "user" => .user,
    _ => throw ArgumentError('Unknown FavoriteType value: $value'),
  };
}
