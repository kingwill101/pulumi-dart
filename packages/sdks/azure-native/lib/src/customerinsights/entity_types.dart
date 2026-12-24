import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of entity.
enum EntityTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueProfile("Profile"),
  valueInteraction("Interaction"),
  valueRelationship("Relationship");

  static EntityTypes fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Profile" => .valueProfile,
    "Interaction" => .valueInteraction,
    "Relationship" => .valueRelationship,
    _ => throw ArgumentError('Unknown EntityTypes value: $value'),
  };
}
