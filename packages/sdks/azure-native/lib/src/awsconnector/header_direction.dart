import 'package:pulumi/pulumi.dart' as pulumi;

/// Property direction
enum HeaderDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aNY("ANY"),
  fORWARD("FORWARD");

  static HeaderDirection fromValue(String value) => switch (value) {
    "ANY" => .aNY,
    "FORWARD" => .fORWARD,
    _ => throw ArgumentError('Unknown HeaderDirection value: $value'),
  };
}
