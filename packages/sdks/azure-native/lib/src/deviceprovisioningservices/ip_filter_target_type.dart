import 'package:pulumi/pulumi.dart' as pulumi;

/// Target for requests captured by this rule.
enum IpFilterTargetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAll("all"),
  valueServiceApi("serviceApi"),
  valueDeviceApi("deviceApi");

  static IpFilterTargetType fromValue(String value) => switch (value) {
    "all" => .valueAll,
    "serviceApi" => .valueServiceApi,
    "deviceApi" => .valueDeviceApi,
    _ => throw ArgumentError('Unknown IpFilterTargetType value: $value'),
  };
}
