// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Offer details for the marketplace that is selected by the user
class const LiftrBaseOfferDetails({
  /// Offer Id for the marketplace offer
  required final pulumi.Input<String> offerId,

  /// Plan Id for the marketplace offer
  required final pulumi.Input<String> planId,

  /// Plan Name for the marketplace offer
  final pulumi.Input<String?>? planName,

  /// Publisher Id for the marketplace offer
  required final pulumi.Input<String> publisherId,

  /// Plan Display Name for the marketplace offer
  final pulumi.Input<String?>? termId,

  /// Plan Display Name for the marketplace offer
  final pulumi.Input<String?>? termUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offerId': offerId,
      'planId': planId,
      'planName': ?planName,
      'publisherId': publisherId,
      'termId': ?termId,
      'termUnit': ?termUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerId: pulumi.decodeInput(map['offerId'], pulumi.decodeString),
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      planName: pulumi.decodeOptionalInput(
        map['planName'],
        pulumi.decodeString,
      ),
      publisherId: pulumi.decodeInput(map['publisherId'], pulumi.decodeString),
      termId: pulumi.decodeOptionalInput(map['termId'], pulumi.decodeString),
      termUnit: pulumi.decodeOptionalInput(
        map['termUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
