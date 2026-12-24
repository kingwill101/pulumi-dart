import 'package:pulumi/pulumi.dart' as pulumi;

/// The OS State. For managed images, use Generalized.
enum OperatingSystemStateTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  generalized("Generalized"),
  specialized("Specialized");

  static OperatingSystemStateTypes fromValue(String value) => switch (value) {
    "Generalized" => .generalized,
    "Specialized" => .specialized,
    _ => throw ArgumentError('Unknown OperatingSystemStateTypes value: $value'),
  };
}
