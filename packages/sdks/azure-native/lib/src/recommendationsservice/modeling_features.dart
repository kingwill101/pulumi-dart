import 'package:pulumi/pulumi.dart' as pulumi;

/// Modeling features controls the set of supported scenarios\models being computed. This can only be set at Modeling creation.
enum ModelingFeatures(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valuePremium("Premium");

  static ModelingFeatures fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown ModelingFeatures value: $value'),
  };
}
