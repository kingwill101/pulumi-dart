import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of IP assignment.
enum IpAssignmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  automatic("Automatic"),
  manual("Manual");

  static IpAssignmentType fromValue(String value) => switch (value) {
    "Automatic" => .automatic,
    "Manual" => .manual,
    _ => throw ArgumentError('Unknown IpAssignmentType value: $value'),
  };
}
