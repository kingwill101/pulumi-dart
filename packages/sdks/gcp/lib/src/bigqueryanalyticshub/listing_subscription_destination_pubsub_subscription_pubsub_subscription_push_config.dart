// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_subscription_destination_pubsub_subscription_pubsub_subscription_push_config_no_wrapper.dart';
import 'listing_subscription_destination_pubsub_subscription_pubsub_subscription_push_config_oidc_token.dart';

class const ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionPushConfig({
  /// Endpoint configuration attributes that can be used to control different aspects of the message delivery.
  /// The only currently supported attribute is `x-goog-version`, which you can use to change the format of the
  /// pushed message. This attribute indicates the version of the data expected by the endpoint. This controls
  /// the shape of the pushed message (i.e., its fields and metadata). If not present during the
  /// `CreateSubscription` call, it will default to the version of the Pub/Sub API used to make such call.
  /// If not present in a `ModifyPushConfig` call, its value will not be changed. `GetSubscription` calls
  /// will always return a valid version, even if the subscription was created without this attribute.
  /// The only supported values for the `x-goog-version` attribute are: `v1beta1`: uses the push format
  /// defined in the v1beta1 Pub/Sub API. `v1` or `v1beta2`: uses the push format defined in the v1 Pub/Sub API.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// When set, the payload to the push endpoint is not wrapped.
  /// Structure is documented below.
  final pulumi.Input<
    ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionPushConfigNoWrapper?
  >?
  noWrapper,

  /// If specified, Pub/Sub will generate and attach an OIDC JWT token as an
  /// Authorization header in the HTTP request for every pushed message.
  /// Structure is documented below.
  final pulumi.Input<
    ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionPushConfigOidcToken?
  >?
  oidcToken,

  /// A URL locating the endpoint to which messages should be pushed.
  /// For example, a Webhook endpoint might use `https://example.com/push`.
  final pulumi.Input<String?>? pushEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'noWrapper':
          ?pulumi.Input.mapOptionalInputValue<
            ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionPushConfigNoWrapper,
            Map<String, dynamic>
          >(noWrapper, (value) => value.toMap()),
      'oidcToken':
          ?pulumi.Input.mapOptionalInputValue<
            ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionPushConfigOidcToken,
            Map<String, dynamic>
          >(oidcToken, (value) => value.toMap()),
      'pushEndpoint': ?pushEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      noWrapper: pulumi.decodeOptionalObjectInput(
        map['noWrapper'],
        ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionPushConfigNoWrapper
            .fromMap,
      ),
      oidcToken: pulumi.decodeOptionalObjectInput(
        map['oidcToken'],
        ListingSubscriptionDestinationPubsubSubscriptionPubsubSubscriptionPushConfigOidcToken
            .fromMap,
      ),
      pushEndpoint: pulumi.decodeOptionalInput(
        map['pushEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
