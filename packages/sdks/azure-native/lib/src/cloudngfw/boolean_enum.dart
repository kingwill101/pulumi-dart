import 'package:pulumi/pulumi.dart' as pulumi;

/// cidr should not be 'any'
enum BooleanEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTRUE("TRUE"),
  valueFALSE("FALSE");

  static BooleanEnum fromValue(String value) => switch (value) {
    "TRUE" => .valueTRUE,
    "FALSE" => .valueFALSE,
    _ => throw ArgumentError('Unknown BooleanEnum value: $value'),
  };
}
