import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of health probe request that is made.
enum HealthProbeRequestType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSet("NotSet"),
  valueGET("GET"),
  valueHEAD("HEAD");

  static HealthProbeRequestType fromValue(String value) => switch (value) {
    "NotSet" => .valueNotSet,
    "GET" => .valueGET,
    "HEAD" => .valueHEAD,
    _ => throw ArgumentError('Unknown HealthProbeRequestType value: $value'),
  };
}
