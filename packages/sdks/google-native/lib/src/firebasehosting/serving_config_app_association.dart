import 'package:pulumi/pulumi.dart' as pulumi;

/// How to handle well known App Association files.
enum ServingConfigAppAssociation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  auto("AUTO"),
  none("NONE");

  static ServingConfigAppAssociation fromValue(String value) => switch (value) {
    "AUTO" => .auto,
    "NONE" => .none,
    _ => throw ArgumentError(
      'Unknown ServingConfigAppAssociation value: $value',
    ),
  };
}
