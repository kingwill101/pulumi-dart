import 'package:pulumi/pulumi.dart' as pulumi;

/// DEPRECATED: This field is no longer supported and will eventually be removed when Apigee Hybrid 1.5/1.6 is no longer supported. Instead, use the `billingType` field inside `DeveloperMonetizationConfig` resource. Flag that specifies the billing account type, prepaid or postpaid.
enum RatePlanPaymentFundingModel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  paymentFundingModelUnspecified("PAYMENT_FUNDING_MODEL_UNSPECIFIED"),
  prepaid("PREPAID"),
  postpaid("POSTPAID");

  static RatePlanPaymentFundingModel fromValue(String value) => switch (value) {
    "PAYMENT_FUNDING_MODEL_UNSPECIFIED" => .paymentFundingModelUnspecified,
    "PREPAID" => .prepaid,
    "POSTPAID" => .postpaid,
    _ => throw ArgumentError(
      'Unknown RatePlanPaymentFundingModel value: $value',
    ),
  };
}
