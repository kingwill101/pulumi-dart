import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether Azure Hybrid Benefit is opted in
enum AzureHybridBenefit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False"),
  valueNotApplicable("NotApplicable");

  static AzureHybridBenefit fromValue(String value) => switch (value) {
    "True" => .valueTrue,
    "False" => .valueFalse,
    "NotApplicable" => .valueNotApplicable,
    _ => throw ArgumentError('Unknown AzureHybridBenefit value: $value'),
  };
}
