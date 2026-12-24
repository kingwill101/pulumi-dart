import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of target entity.
enum EntityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueProfile("Profile"),
  valueInteraction("Interaction"),
  valueRelationship("Relationship");

  static EntityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Profile" => .valueProfile,
    "Interaction" => .valueInteraction,
    "Relationship" => .valueRelationship,
    _ => throw ArgumentError('Unknown EntityType value: $value'),
  };
}
