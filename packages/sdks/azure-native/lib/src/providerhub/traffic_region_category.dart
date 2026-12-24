import 'package:pulumi/pulumi.dart' as pulumi;

/// The next traffic region.
enum TrafficRegionCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  canary("Canary"),
  lowTraffic("LowTraffic"),
  mediumTraffic("MediumTraffic"),
  highTraffic("HighTraffic"),
  none("None"),
  restOfTheWorldGroupOne("RestOfTheWorldGroupOne"),
  restOfTheWorldGroupTwo("RestOfTheWorldGroupTwo");

  static TrafficRegionCategory fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Canary" => .canary,
    "LowTraffic" => .lowTraffic,
    "MediumTraffic" => .mediumTraffic,
    "HighTraffic" => .highTraffic,
    "None" => .none,
    "RestOfTheWorldGroupOne" => .restOfTheWorldGroupOne,
    "RestOfTheWorldGroupTwo" => .restOfTheWorldGroupTwo,
    _ => throw ArgumentError('Unknown TrafficRegionCategory value: $value'),
  };
}
