// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'saas_properties_response_term.dart';

/// saas properties
class const SaasResourceResponseProperties({
  /// Whether the SaaS subscription will auto renew upon term end.
  final pulumi.Input<bool?>? autoRenew,

  /// The created date of this resource.
  required final pulumi.Input<String> created,

  /// Whether the current term is a Free Trial term
  final pulumi.Input<bool?>? isFreeTrial,

  /// The last modifier date if this resource.
  final pulumi.Input<String?>? lastModified,

  /// The offer id.
  final pulumi.Input<String?>? offerId,

  /// The metadata about the SaaS subscription such as the AzureSubscriptionId and ResourceUri.
  final pulumi.Input<Map<String, String>?>? paymentChannelMetadata,

  /// The Payment channel for the SaasSubscription.
  final pulumi.Input<String?>? paymentChannelType,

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

  /// The SaaS Subscription Status.
  final pulumi.Input<String?>? status,

  /// The current Term object.
  final pulumi.Input<SaasPropertiesResponseTerm?>? term,

  /// The current Term id.
  final pulumi.Input<String?>? termId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'created': created,
      'isFreeTrial': ?isFreeTrial,
      'lastModified': ?lastModified,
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
      'status': ?status,
      'term':
          ?pulumi.Input.mapOptionalInputValue<
            SaasPropertiesResponseTerm,
            Map<String, dynamic>
          >(term, (value) => value.toMap()),
      'termId': ?termId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      isFreeTrial: pulumi.decodeOptionalInput(
        map['isFreeTrial'],
        pulumi.decodeBool,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      offerId: pulumi.decodeOptionalInput(map['offerId'], pulumi.decodeString),
      paymentChannelMetadata: pulumi.decodeOptionalInput(
        map['paymentChannelMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      paymentChannelType: pulumi.decodeOptionalInput(
        map['paymentChannelType'],
        pulumi.decodeString,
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
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      term: pulumi.decodeOptionalObjectInput(
        map['term'],
        SaasPropertiesResponseTerm.fromMap,
      ),
      termId: pulumi.decodeOptionalInput(map['termId'], pulumi.decodeString),
    );
  }
}
