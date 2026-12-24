// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// properties for creation saas
class const SaasCreationProperties({
  /// Whether the SaaS subscription will auto renew upon term end.
  final pulumi.Input<bool?>? autoRenew,

  /// The offer id.
  final pulumi.Input<String?>? offerId,

  /// The metadata about the SaaS subscription such as the AzureSubscriptionId and ResourceUri.
  final pulumi.Input<Map<String, String>?>? paymentChannelMetadata,

  /// The Payment channel for the SaasSubscription.
  final pulumi.Input<dynamic>? paymentChannelType,

  /// The publisher id.
  final pulumi.Input<String?>? publisherId,

  /// The environment in the publisher side for this resource.
  final pulumi.Input<String?>? publisherTestEnvironment,

  /// The seat count.
  final pulumi.Input<double?>? quantity,

  /// The SaaS resource name.
  final pulumi.Input<String?>? saasResourceName,

  /// The saas session id used for dev service migration request.
  final pulumi.Input<String?>? saasSessionId,

  /// The saas subscription id used for tenant to subscription level migration request.
  final pulumi.Input<String?>? saasSubscriptionId,

  /// The plan id.
  final pulumi.Input<String?>? skuId,

  /// The current Term id.
  final pulumi.Input<String?>? termId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'offerId': ?offerId,
      'paymentChannelMetadata': ?paymentChannelMetadata,
      'paymentChannelType': ?paymentChannelType,
      'publisherId': ?publisherId,
      'publisherTestEnvironment': ?publisherTestEnvironment,
      'quantity': ?quantity,
      'saasResourceName': ?saasResourceName,
      'saasSessionId': ?saasSessionId,
      'saasSubscriptionId': ?saasSubscriptionId,
      'skuId': ?skuId,
      'termId': ?termId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      offerId: pulumi.decodeOptionalInput(map['offerId'], pulumi.decodeString),
      paymentChannelMetadata: pulumi.decodeOptionalInput(
        map['paymentChannelMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      paymentChannelType: pulumi.decodeOptionalInput(
        map['paymentChannelType'],
        (value) => value,
      ),
      publisherId: pulumi.decodeOptionalInput(
        map['publisherId'],
        pulumi.decodeString,
      ),
      publisherTestEnvironment: pulumi.decodeOptionalInput(
        map['publisherTestEnvironment'],
        pulumi.decodeString,
      ),
      quantity: pulumi.decodeOptionalInput(
        map['quantity'],
        pulumi.decodeNumber,
      ),
      saasResourceName: pulumi.decodeOptionalInput(
        map['saasResourceName'],
        pulumi.decodeString,
      ),
      saasSessionId: pulumi.decodeOptionalInput(
        map['saasSessionId'],
        pulumi.decodeString,
      ),
      saasSubscriptionId: pulumi.decodeOptionalInput(
        map['saasSubscriptionId'],
        pulumi.decodeString,
      ),
      skuId: pulumi.decodeOptionalInput(map['skuId'], pulumi.decodeString),
      termId: pulumi.decodeOptionalInput(map['termId'], pulumi.decodeString),
    );
  }
}
