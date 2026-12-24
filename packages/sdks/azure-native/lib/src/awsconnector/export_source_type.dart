import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ExportSourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cLUSTER("CLUSTER"),
  sNAPSHOT("SNAPSHOT");

  static ExportSourceType fromValue(String value) => switch (value) {
    "CLUSTER" => .cLUSTER,
    "SNAPSHOT" => .sNAPSHOT,
    _ => throw ArgumentError('Unknown ExportSourceType value: $value'),
  };
}
