import 'package:pulumi/pulumi.dart' as pulumi;

/// The V3 alert property
enum AlertProperty(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAlertLink("AlertLink"),
  valueConfidenceLevel("ConfidenceLevel"),
  valueConfidenceScore("ConfidenceScore"),
  valueExtendedLinks("ExtendedLinks"),
  valueProductName("ProductName"),
  valueProviderName("ProviderName"),
  valueProductComponentName("ProductComponentName"),
  valueRemediationSteps("RemediationSteps"),
  valueTechniques("Techniques");

  static AlertProperty fromValue(String value) => switch (value) {
    "AlertLink" => .valueAlertLink,
    "ConfidenceLevel" => .valueConfidenceLevel,
    "ConfidenceScore" => .valueConfidenceScore,
    "ExtendedLinks" => .valueExtendedLinks,
    "ProductName" => .valueProductName,
    "ProviderName" => .valueProviderName,
    "ProductComponentName" => .valueProductComponentName,
    "RemediationSteps" => .valueRemediationSteps,
    "Techniques" => .valueTechniques,
    _ => throw ArgumentError('Unknown AlertProperty value: $value'),
  };
}
