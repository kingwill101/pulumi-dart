import 'package:pulumi/pulumi.dart' as pulumi;

/// The NFVI type.
enum NFVIType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAzureArcKubernetes("AzureArcKubernetes"),
  valueAzureCore("AzureCore"),
  valueAzureOperatorNexus("AzureOperatorNexus");

  static NFVIType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "AzureArcKubernetes" => .valueAzureArcKubernetes,
    "AzureCore" => .valueAzureCore,
    "AzureOperatorNexus" => .valueAzureOperatorNexus,
    _ => throw ArgumentError('Unknown NFVIType value: $value'),
  };
}
