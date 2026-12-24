import 'package:pulumi/pulumi.dart' as pulumi;

/// Based on this option layer3 parameters are mandatory. Example: True/False
enum BooleanEnumProperty(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static BooleanEnumProperty fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    _ => throw ArgumentError('Unknown BooleanEnumProperty value: $value'),
  };
}
