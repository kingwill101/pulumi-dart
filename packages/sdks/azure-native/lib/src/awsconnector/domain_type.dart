import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum DomainType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("standard"),
  vpc("vpc");

  static DomainType fromValue(String value) => switch (value) {
    "standard" => .standard,
    "vpc" => .vpc,
    _ => throw ArgumentError('Unknown DomainType value: $value'),
  };
}
