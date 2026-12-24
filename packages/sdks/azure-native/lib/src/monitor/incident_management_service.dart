import 'package:pulumi/pulumi.dart' as pulumi;

/// The incident management service type
enum IncidentManagementService(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  icm("Icm");

  static IncidentManagementService fromValue(String value) => switch (value) {
    "Icm" => .icm,
    _ => throw ArgumentError('Unknown IncidentManagementService value: $value'),
  };
}
