import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents type of the object being operated on. Possible values are primary or contributor.
enum MaccEntityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  primary("Primary"),
  contributor("Contributor");

  static MaccEntityType fromValue(String value) => switch (value) {
    "Primary" => .primary,
    "Contributor" => .contributor,
    _ => throw ArgumentError('Unknown MaccEntityType value: $value'),
  };
}
