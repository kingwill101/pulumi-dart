import 'package:pulumi/pulumi.dart' as pulumi;

/// Stream governance configuration
enum Package(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eSSENTIALS("ESSENTIALS"),
  aDVANCED("ADVANCED");

  static Package fromValue(String value) => switch (value) {
    "ESSENTIALS" => .eSSENTIALS,
    "ADVANCED" => .aDVANCED,
    _ => throw ArgumentError('Unknown Package value: $value'),
  };
}
