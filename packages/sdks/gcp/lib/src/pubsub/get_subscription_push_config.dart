// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subscription_push_config_no_wrapper.dart';
import 'get_subscription_push_config_oidc_token.dart';

class const GetSubscriptionPushConfig({
  /// Endpoint configuration attributes.
  ///
  /// Every endpoint has a set of API supported attributes that can
  /// be used to control different aspects of the message delivery.
  ///
  /// The currently supported attribute is x-goog-version, which you
  /// can use to change the format of the pushed message. This
  /// attribute indicates the version of the data expected by
  /// the endpoint. This controls the shape of the pushed message
  /// (i.e., its fields and metadata). The endpoint version is
  /// based on the version of the Pub/Sub API.
  ///
  /// If not present during the subscriptions.create call,
  /// it will default to the version of the API used to make
  /// such call. If not present during a subscriptions.modifyPushConfig
  /// call, its value will not be changed. subscriptions.get
  /// calls will always return a valid version, even if the
  /// subscription was created without this attribute.
  ///
  /// The possible values for this attribute are:
  ///
  /// - v1beta1: uses the push format defined in the v1beta1 Pub/Sub API.
  /// - v1 or v1beta2: uses the push format defined in the v1 Pub/Sub API.
  required final pulumi.Input<Map<String, String>> attributes,

  /// When set, the payload to the push endpoint is not wrapped.Sets the
  /// 'data' field as the HTTP body for delivery.
  required final pulumi.Input<List<GetSubscriptionPushConfigNoWrapper>>
  noWrappers,

  /// If specified, Pub/Sub will generate and attach an OIDC JWT token as
  /// an Authorization header in the HTTP request for every pushed message.
  required final pulumi.Input<List<GetSubscriptionPushConfigOidcToken>>
  oidcTokens,

  /// A URL locating the endpoint to which messages should be pushed.
  /// For example, a Webhook endpoint might use
  /// "https://example.com/push".
  required final pulumi.Input<String> pushEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': attributes,
      'noWrappers':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionPushConfigNoWrapper>,
            List<Map<String, dynamic>>
          >(
            noWrappers,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionPushConfigNoWrapper,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'oidcTokens':
          pulumi.Input.mapInputValue<
            List<GetSubscriptionPushConfigOidcToken>,
            List<Map<String, dynamic>>
          >(
            oidcTokens,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionPushConfigOidcToken,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pushEndpoint': pushEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      noWrappers: pulumi.decodeInput(
        map['noWrappers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionPushConfigNoWrapper.fromMap,
        ),
      ),
      oidcTokens: pulumi.decodeInput(
        map['oidcTokens'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionPushConfigOidcToken.fromMap,
        ),
      ),
      pushEndpoint: pulumi.decodeInput(
        map['pushEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
