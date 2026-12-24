import 'package:pulumi/pulumi.dart' as pulumi;

/// The Relationship Cardinality.
enum CardinalityTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOneToOne("OneToOne"),
  valueOneToMany("OneToMany"),
  valueManyToMany("ManyToMany");

  static CardinalityTypes fromValue(String value) => switch (value) {
    "OneToOne" => .valueOneToOne,
    "OneToMany" => .valueOneToMany,
    "ManyToMany" => .valueManyToMany,
    _ => throw ArgumentError('Unknown CardinalityTypes value: $value'),
  };
}
