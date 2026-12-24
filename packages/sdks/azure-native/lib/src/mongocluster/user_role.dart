import 'package:pulumi/pulumi.dart' as pulumi;

/// The role that is assigned to the user on the database scope.
enum UserRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseOwner("dbOwner");

  static UserRole fromValue(String value) => switch (value) {
    "dbOwner" => .databaseOwner,
    _ => throw ArgumentError('Unknown UserRole value: $value'),
  };
}
