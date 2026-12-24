import 'package:pulumi/pulumi.dart' as pulumi;

/// This field is required to be implemented by the Resource Provider if the service has more than one tier, but is not required on a PUT.
enum SkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFree("Free"),
  valueBasic("Basic"),
  valueStandard("Standard"),
  valuePremium("Premium"),
  valueEnterprise("Enterprise");

  static SkuTier fromValue(String value) => switch (value) {
    "Free" => .valueFree,
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    "Enterprise" => .valueEnterprise,
    _ => throw ArgumentError('Unknown SkuTier value: $value'),
  };
}
