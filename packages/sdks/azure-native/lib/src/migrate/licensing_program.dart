import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the licensing program.
enum LicensingProgram(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  retail("Retail"),
  unknown("Unknown"),
  eA("EA"),
  mCA("MCA");

  static LicensingProgram fromValue(String value) => switch (value) {
    "Retail" => .retail,
    "Unknown" => .unknown,
    "EA" => .eA,
    "MCA" => .mCA,
    _ => throw ArgumentError('Unknown LicensingProgram value: $value'),
  };
}
