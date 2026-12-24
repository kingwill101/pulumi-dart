import 'package:pulumi/pulumi.dart' as pulumi;

/// The DB scale method.
enum SAPDatabaseScaleMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  scaleUp("ScaleUp");

  static SAPDatabaseScaleMethod fromValue(String value) => switch (value) {
    "ScaleUp" => .scaleUp,
    _ => throw ArgumentError('Unknown SAPDatabaseScaleMethod value: $value'),
  };
}
