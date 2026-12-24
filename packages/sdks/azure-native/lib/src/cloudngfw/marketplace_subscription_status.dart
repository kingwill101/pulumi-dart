import 'package:pulumi/pulumi.dart' as pulumi;

/// Marketplace Subscription Status
enum MarketplaceSubscriptionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePendingFulfillmentStart("PendingFulfillmentStart"),
  valueSubscribed("Subscribed"),
  valueSuspended("Suspended"),
  valueUnsubscribed("Unsubscribed"),
  valueNotStarted("NotStarted"),
  valueFulfillmentRequested("FulfillmentRequested");

  static MarketplaceSubscriptionStatus fromValue(String value) =>
      switch (value) {
        "PendingFulfillmentStart" => .valuePendingFulfillmentStart,
        "Subscribed" => .valueSubscribed,
        "Suspended" => .valueSuspended,
        "Unsubscribed" => .valueUnsubscribed,
        "NotStarted" => .valueNotStarted,
        "FulfillmentRequested" => .valueFulfillmentRequested,
        _ => throw ArgumentError(
          'Unknown MarketplaceSubscriptionStatus value: $value',
        ),
      };
}
