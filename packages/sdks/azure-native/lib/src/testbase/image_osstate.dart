import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom image OS state.
enum ImageOSState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeneralized("Generalized"),
  valueSpecialized("Specialized");

  static ImageOSState fromValue(String value) => switch (value) {
    "Generalized" => .valueGeneralized,
    "Specialized" => .valueSpecialized,
    _ => throw ArgumentError('Unknown ImageOSState value: $value'),
  };
}
