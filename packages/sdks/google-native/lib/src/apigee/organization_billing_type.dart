import 'package:pulumi/pulumi.dart' as pulumi;

/// Billing type of the Apigee organization. See [Apigee pricing](https://cloud.google.com/apigee/pricing).
enum OrganizationBillingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  billingTypeUnspecified("BILLING_TYPE_UNSPECIFIED"),
  subscription("SUBSCRIPTION"),
  evaluation("EVALUATION"),
  payg("PAYG");

  static OrganizationBillingType fromValue(String value) => switch (value) {
    "BILLING_TYPE_UNSPECIFIED" => .billingTypeUnspecified,
    "SUBSCRIPTION" => .subscription,
    "EVALUATION" => .evaluation,
    "PAYG" => .payg,
    _ => throw ArgumentError('Unknown OrganizationBillingType value: $value'),
  };
}
