// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// properties for creation professionalService
class const ProfessionalServiceCreationProperties({
  /// Whether the ProfessionalService subscription will auto renew upon term end.
  final pulumi.Input<bool?>? autoRenew,

  /// The billing period eg P1M,P1Y for monthly,yearly respectively
  final pulumi.Input<String?>? billingPeriod,

  /// The offer id.
  final pulumi.Input<String?>? offerId,

  /// The publisher id.
  final pulumi.Input<String?>? publisherId,

  /// The quote id which the ProfessionalService will be purchase with.
  final pulumi.Input<String?>? quoteId,

  /// The plan id.
  final pulumi.Input<String?>? skuId,

  /// The store front which initiates the purchase.
  final pulumi.Input<String?>? storeFront,

  /// The unit term eg P1M,P1Y,P2Y,P3Y meaning month,1year,2year,3year respectively
  final pulumi.Input<String?>? termUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'billingPeriod': ?billingPeriod,
      'offerId': ?offerId,
      'publisherId': ?publisherId,
      'quoteId': ?quoteId,
      'skuId': ?skuId,
      'storeFront': ?storeFront,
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
      offerId: pulumi.decodeOptionalInput(map['offerId'], pulumi.decodeString),
      publisherId: pulumi.decodeOptionalInput(
        map['publisherId'],
        pulumi.decodeString,
      ),
      quoteId: pulumi.decodeOptionalInput(map['quoteId'], pulumi.decodeString),
      skuId: pulumi.decodeOptionalInput(map['skuId'], pulumi.decodeString),
      storeFront: pulumi.decodeOptionalInput(
        map['storeFront'],
        pulumi.decodeString,
      ),
      termUnit: pulumi.decodeOptionalInput(
        map['termUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
