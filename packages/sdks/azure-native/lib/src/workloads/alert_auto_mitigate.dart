import 'package:pulumi/pulumi.dart' as pulumi;

/// The value that indicates whether the alert should be automatically resolved or not. The default is Disable.
enum AlertAutoMitigate(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enable("Enable"),
  disable("Disable");

  static AlertAutoMitigate fromValue(String value) => switch (value) {
    "Enable" => .enable,
    "Disable" => .disable,
    _ => throw ArgumentError('Unknown AlertAutoMitigate value: $value'),
  };
}
