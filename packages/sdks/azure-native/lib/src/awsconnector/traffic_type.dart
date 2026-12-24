import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of traffic to log. You can log traffic that the resource accepts or rejects, or all traffic.
enum TrafficType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aCCEPT("ACCEPT"),
  aLL("ALL"),
  rEJECT("REJECT");

  static TrafficType fromValue(String value) => switch (value) {
    "ACCEPT" => .aCCEPT,
    "ALL" => .aLL,
    "REJECT" => .rEJECT,
    _ => throw ArgumentError('Unknown TrafficType value: $value'),
  };
}
