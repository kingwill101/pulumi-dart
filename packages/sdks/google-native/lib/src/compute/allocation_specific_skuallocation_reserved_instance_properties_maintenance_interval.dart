import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the frequency of planned maintenance events. The accepted values are: `PERIODIC`.
enum AllocationSpecificSKUAllocationReservedInstancePropertiesMaintenanceInterval(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  asNeeded("AS_NEEDED"),
  periodic("PERIODIC"),
  recurrent("RECURRENT");

  static AllocationSpecificSKUAllocationReservedInstancePropertiesMaintenanceInterval
  fromValue(String value) => switch (value) {
    "AS_NEEDED" => .asNeeded,
    "PERIODIC" => .periodic,
    "RECURRENT" => .recurrent,
    _ => throw ArgumentError(
      'Unknown AllocationSpecificSKUAllocationReservedInstancePropertiesMaintenanceInterval value: $value',
    ),
  };
}
