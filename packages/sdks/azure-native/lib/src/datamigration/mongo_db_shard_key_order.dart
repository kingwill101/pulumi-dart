import 'package:pulumi/pulumi.dart' as pulumi;

/// The field ordering
enum MongoDbShardKeyOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueForward("Forward"),
  valueReverse("Reverse"),
  valueHashed("Hashed");

  static MongoDbShardKeyOrder fromValue(String value) => switch (value) {
    "Forward" => .valueForward,
    "Reverse" => .valueReverse,
    "Hashed" => .valueHashed,
    _ => throw ArgumentError('Unknown MongoDbShardKeyOrder value: $value'),
  };
}
