import 'package:pulumi/pulumi.dart' as pulumi;

/// Availability type. Potential values: * `ZONAL`: The instance serves data from only one zone. Outages in that zone affect data accessibility. * `REGIONAL`: The instance can serve data from more than one zone in a region (it is highly available)./ For more information, see [Overview of the High Availability Configuration](https://cloud.google.com/sql/docs/mysql/high-availability).
enum SettingsAvailabilityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlAvailabilityTypeUnspecified("SQL_AVAILABILITY_TYPE_UNSPECIFIED"),
  zonal("ZONAL"),
  regional("REGIONAL");

  static SettingsAvailabilityType fromValue(String value) => switch (value) {
    "SQL_AVAILABILITY_TYPE_UNSPECIFIED" => .sqlAvailabilityTypeUnspecified,
    "ZONAL" => .zonal,
    "REGIONAL" => .regional,
    _ => throw ArgumentError('Unknown SettingsAvailabilityType value: $value'),
  };
}
