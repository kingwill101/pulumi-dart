// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'professional_service_properties_response_term.dart';

/// professionalService properties
class const ProfessionalServiceResourceResponseProperties({
  /// Whether the ProfessionalService subscription will auto renew upon term end.
  final pulumi.Input<bool?>? autoRenew,

  /// The billing period eg P1M,P1Y for monthly,yearly respectively
  final pulumi.Input<String?>? billingPeriod,

  /// The created date of this resource.
  required final pulumi.Input<String> created,

  /// Whether the current term is a Free Trial term
  final pulumi.Input<bool?>? isFreeTrial,

  /// The last modifier date if this resource.
  final pulumi.Input<String?>? lastModified,

  /// The offer id.
  final pulumi.Input<String?>? offerId,

  /// The metadata about the ProfessionalService subscription such as the AzureSubscriptionId and ResourceUri.
  final pulumi.Input<Map<String, String>?>? paymentChannelMetadata,

  /// The Payment channel for the ProfessionalServiceSubscription.
  final pulumi.Input<String?>? paymentChannelType,

  /// The publisher id.
  final pulumi.Input<String?>? publisherId,

  /// The quote id which the ProfessionalService will be purchase with.
  final pulumi.Input<String?>? quoteId,

  /// The plan id.
  final pulumi.Input<String?>? skuId,

  /// The ProfessionalService Subscription Status.
  final pulumi.Input<String?>? status,

  /// The store front which initiates the purchase.
  final pulumi.Input<String?>? storeFront,

  /// The current Term object.
  final pulumi.Input<ProfessionalServicePropertiesResponseTerm?>? term,

  /// The unit term eg P1M,P1Y,P2Y,P3Y meaning month,1year,2year,3year respectively
  final pulumi.Input<String?>? termUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'billingPeriod': ?billingPeriod,
      'created': created,
      'isFreeTrial': ?isFreeTrial,
      'lastModified': ?lastModified,
      'offerId': ?offerId,
      'paymentChannelMetadata': ?paymentChannelMetadata,
      'paymentChannelType': ?paymentChannelType,
      'publisherId': ?publisherId,
      'quoteId': ?quoteId,
      'skuId': ?skuId,
      'status': ?status,
      'storeFront': ?storeFront,
      'term':
          ?pulumi.Input.mapOptionalInputValue<
            ProfessionalServicePropertiesResponseTerm,
            Map<String, dynamic>
          >(term, (value) => value.toMap()),
      'termUnit': ?termUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      billingPeriod: pulumi.decodeOptionalInput(
        map['billingPeriod'],
        pulumi.decodeString,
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
      quoteId: pulumi.decodeOptionalInput(map['quoteId'], pulumi.decodeString),
      skuId: pulumi.decodeOptionalInput(map['skuId'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storeFront: pulumi.decodeOptionalInput(
        map['storeFront'],
        pulumi.decodeString,
      ),
      term: pulumi.decodeOptionalObjectInput(
        map['term'],
        ProfessionalServicePropertiesResponseTerm.fromMap,
      ),
      termUnit: pulumi.decodeOptionalInput(
        map['termUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
