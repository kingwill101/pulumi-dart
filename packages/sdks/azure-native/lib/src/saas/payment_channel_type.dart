import 'package:pulumi/pulumi.dart' as pulumi;

/// The Payment channel for the SaasSubscription.
enum PaymentChannelType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSubscriptionDelegated("SubscriptionDelegated"),
  valueCustomerDelegated("CustomerDelegated");

  static PaymentChannelType fromValue(String value) => switch (value) {
    "SubscriptionDelegated" => .valueSubscriptionDelegated,
    "CustomerDelegated" => .valueCustomerDelegated,
    _ => throw ArgumentError('Unknown PaymentChannelType value: $value'),
  };
}
