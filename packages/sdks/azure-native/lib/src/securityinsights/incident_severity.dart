import 'package:pulumi/pulumi.dart' as pulumi;

/// The severity of the incident
enum IncidentSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHigh("High"),
  valueMedium("Medium"),
  valueLow("Low"),
  valueInformational("Informational");

  static IncidentSeverity fromValue(String value) => switch (value) {
    "High" => .valueHigh,
    "Medium" => .valueMedium,
    "Low" => .valueLow,
    "Informational" => .valueInformational,
    _ => throw ArgumentError('Unknown IncidentSeverity value: $value'),
  };
}
