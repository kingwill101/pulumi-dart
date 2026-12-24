import 'package:pulumi/pulumi.dart' as pulumi;

/// Link type (GEO, NAMED, STANDBY). Update operation does not support NAMED.
enum ReplicationLinkType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGEO("GEO"),
  valueNAMED("NAMED"),
  valueSTANDBY("STANDBY");

  static ReplicationLinkType fromValue(String value) => switch (value) {
    "GEO" => .valueGEO,
    "NAMED" => .valueNAMED,
    "STANDBY" => .valueSTANDBY,
    _ => throw ArgumentError('Unknown ReplicationLinkType value: $value'),
  };
}
