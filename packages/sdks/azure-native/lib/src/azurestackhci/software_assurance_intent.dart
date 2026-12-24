import 'package:pulumi/pulumi.dart' as pulumi;

/// Customer Intent for Software Assurance Benefit.
enum SoftwareAssuranceIntent(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnable("Enable"),
  valueDisable("Disable");

  static SoftwareAssuranceIntent fromValue(String value) => switch (value) {
    "Enable" => .valueEnable,
    "Disable" => .valueDisable,
    _ => throw ArgumentError('Unknown SoftwareAssuranceIntent value: $value'),
  };
}
