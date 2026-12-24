import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the frequency of planned maintenance events.
enum HostMaintenancePolicyMaintenanceInterval(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  maintenanceIntervalUnspecified("MAINTENANCE_INTERVAL_UNSPECIFIED"),
  asNeeded("AS_NEEDED"),
  periodic("PERIODIC");

  static HostMaintenancePolicyMaintenanceInterval fromValue(String value) =>
      switch (value) {
        "MAINTENANCE_INTERVAL_UNSPECIFIED" => .maintenanceIntervalUnspecified,
        "AS_NEEDED" => .asNeeded,
        "PERIODIC" => .periodic,
        _ => throw ArgumentError(
          'Unknown HostMaintenancePolicyMaintenanceInterval value: $value',
        ),
      };
}
