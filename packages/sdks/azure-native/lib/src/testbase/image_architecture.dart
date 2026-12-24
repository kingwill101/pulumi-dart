import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom image architecture.
enum ImageArchitecture(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueX64("x64");

  static ImageArchitecture fromValue(String value) => switch (value) {
    "x64" => .valueX64,
    _ => throw ArgumentError('Unknown ImageArchitecture value: $value'),
  };
}
