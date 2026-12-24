// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_subscription_destination_pubsub_subscription_pubsub_subscription.dart';

class const ListingSubscriptionDestinationPubsubSubscription({
  /// Destination Pub/Sub subscription resource.
  /// Structure is documented below.
  required final pulumi.Input<
    ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscription
  >
  pubsubSubscription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsubSubscription':
          pulumi.Input.mapInputValue<
            ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscription,
            Map<String, dynamic>
          >(pubsubSubscription, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsubSubscription: pulumi.decodeObjectInput(
        map['pubsubSubscription'],
        ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscription
            .fromMap,
      ),
    );
  }
}
