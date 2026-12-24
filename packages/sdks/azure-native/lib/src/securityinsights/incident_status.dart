import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the incident
enum IncidentStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNew("New"),
  valueActive("Active"),
  valueClosed("Closed");

  static IncidentStatus fromValue(String value) => switch (value) {
    "New" => .valueNew,
    "Active" => .valueActive,
    "Closed" => .valueClosed,
    _ => throw ArgumentError('Unknown IncidentStatus value: $value'),
  };
}
