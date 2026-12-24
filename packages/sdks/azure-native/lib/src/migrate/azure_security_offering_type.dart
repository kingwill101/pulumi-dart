import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure security offering type.
enum AzureSecurityOfferingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nO("NO"),
  mDC("MDC");

  static AzureSecurityOfferingType fromValue(String value) => switch (value) {
    "NO" => .nO,
    "MDC" => .mDC,
    _ => throw ArgumentError('Unknown AzureSecurityOfferingType value: $value'),
  };
}
