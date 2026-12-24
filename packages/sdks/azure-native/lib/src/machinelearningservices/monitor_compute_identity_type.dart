import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Specifies the type of identity to use within the monitoring jobs.
enum MonitorComputeIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  amlToken("AmlToken"),
  managedIdentity("ManagedIdentity");

  static MonitorComputeIdentityType fromValue(String value) => switch (value) {
    "AmlToken" => .amlToken,
    "ManagedIdentity" => .managedIdentity,
    _ => throw ArgumentError(
      'Unknown MonitorComputeIdentityType value: $value',
    ),
  };
}
