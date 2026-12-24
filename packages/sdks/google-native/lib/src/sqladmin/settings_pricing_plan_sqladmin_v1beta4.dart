import 'package:pulumi/pulumi.dart' as pulumi;

/// The pricing plan for this instance. This can be either `PER_USE` or `PACKAGE`. Only `PER_USE` is supported for Second Generation instances.
enum SettingsPricingPlanSqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlPricingPlanUnspecified("SQL_PRICING_PLAN_UNSPECIFIED"),
  package("PACKAGE"),
  perUse("PER_USE");

  static SettingsPricingPlanSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_PRICING_PLAN_UNSPECIFIED" => .sqlPricingPlanUnspecified,
        "PACKAGE" => .package,
        "PER_USE" => .perUse,
        _ => throw ArgumentError(
          'Unknown SettingsPricingPlanSqladminV1beta4 value: $value',
        ),
      };
}
