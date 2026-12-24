import 'package:pulumi/pulumi.dart' as pulumi;

/// Databases secondary type on partner server.
enum FailoverGroupDatabasesSecondaryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeo("Geo"),
  valueStandby("Standby");

  static FailoverGroupDatabasesSecondaryType fromValue(String value) =>
      switch (value) {
        "Geo" => .valueGeo,
        "Standby" => .valueStandby,
        _ => throw ArgumentError(
          'Unknown FailoverGroupDatabasesSecondaryType value: $value',
        ),
      };
}
