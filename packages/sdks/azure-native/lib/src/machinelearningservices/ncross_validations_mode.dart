import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Mode for determining N-Cross validations.
enum NCrossValidationsMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  auto("Auto"),
  custom("Custom");

  static NCrossValidationsMode fromValue(String value) => switch (value) {
    "Auto" => .auto,
    "Custom" => .custom,
    _ => throw ArgumentError('Unknown NCrossValidationsMode value: $value'),
  };
}
