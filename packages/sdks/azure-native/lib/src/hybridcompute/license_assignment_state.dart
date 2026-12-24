import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the license assignment state (Assigned or NotAssigned).
enum LicenseAssignmentState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAssigned("Assigned"),
  valueNotAssigned("NotAssigned");

  static LicenseAssignmentState fromValue(String value) => switch (value) {
    "Assigned" => .valueAssigned,
    "NotAssigned" => .valueNotAssigned,
    _ => throw ArgumentError('Unknown LicenseAssignmentState value: $value'),
  };
}
