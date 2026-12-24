// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MarketplacePlanResponse({
  /// The identifying name of the Offer of the Marketplace Plan.
  required final pulumi.Input<String> offerId,

  /// The identifying name of the Plan of the Marketplace Plan.
  required final pulumi.Input<String> planId,

  /// The identifying name of the Publisher of the Marketplace Plan.
  required final pulumi.Input<String> publisherId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'offerId': offerId,
      'planId': planId,
      'publisherId': publisherId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      offerId: pulumi.decodeInput(map['offerId'], pulumi.decodeString),
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeString),
      publisherId: pulumi.decodeInput(map['publisherId'], pulumi.decodeString),
    );
  }
}
