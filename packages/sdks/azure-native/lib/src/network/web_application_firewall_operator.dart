import 'package:pulumi/pulumi.dart' as pulumi;

/// The operator to be matched.
enum WebApplicationFirewallOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPMatch("IPMatch"),
  valueEqual("Equal"),
  valueContains("Contains"),
  valueLessThan("LessThan"),
  valueGreaterThan("GreaterThan"),
  valueLessThanOrEqual("LessThanOrEqual"),
  valueGreaterThanOrEqual("GreaterThanOrEqual"),
  valueBeginsWith("BeginsWith"),
  valueEndsWith("EndsWith"),
  valueRegex("Regex"),
  valueGeoMatch("GeoMatch"),
  valueAny("Any");

  static WebApplicationFirewallOperator fromValue(String value) =>
      switch (value) {
        "IPMatch" => .valueIPMatch,
        "Equal" => .valueEqual,
        "Contains" => .valueContains,
        "LessThan" => .valueLessThan,
        "GreaterThan" => .valueGreaterThan,
        "LessThanOrEqual" => .valueLessThanOrEqual,
        "GreaterThanOrEqual" => .valueGreaterThanOrEqual,
        "BeginsWith" => .valueBeginsWith,
        "EndsWith" => .valueEndsWith,
        "Regex" => .valueRegex,
        "GeoMatch" => .valueGeoMatch,
        "Any" => .valueAny,
        _ => throw ArgumentError(
          'Unknown WebApplicationFirewallOperator value: $value',
        ),
      };
}
