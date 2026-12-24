import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated: This field will be ignored and should not be set. Customer's billing structure.
enum MultiClusterIngressFeatureSpecBilling(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  billingUnspecified("BILLING_UNSPECIFIED"),
  payAsYouGo("PAY_AS_YOU_GO"),
  anthosLicense("ANTHOS_LICENSE");

  static MultiClusterIngressFeatureSpecBilling fromValue(String value) =>
      switch (value) {
        "BILLING_UNSPECIFIED" => .billingUnspecified,
        "PAY_AS_YOU_GO" => .payAsYouGo,
        "ANTHOS_LICENSE" => .anthosLicense,
        _ => throw ArgumentError(
          'Unknown MultiClusterIngressFeatureSpecBilling value: $value',
        ),
      };
}
