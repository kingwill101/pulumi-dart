import 'package:pulumi/pulumi.dart' as pulumi;

/// The usage indicator.
enum UsageIndicator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueTest("Test"),
  valueInformation("Information"),
  valueProduction("Production");

  static UsageIndicator fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Test" => .valueTest,
    "Information" => .valueInformation,
    "Production" => .valueProduction,
    _ => throw ArgumentError('Unknown UsageIndicator value: $value'),
  };
}
