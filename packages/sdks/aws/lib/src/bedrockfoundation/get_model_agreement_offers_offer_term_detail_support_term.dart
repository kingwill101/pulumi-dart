// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetModelAgreementOffersOfferTermDetailSupportTerm({
  /// Refund policy description.
  required final pulumi.Input<String> refundPolicyDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'refundPolicyDescription': refundPolicyDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      refundPolicyDescription: pulumi.decodeInput(
        map['refundPolicyDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
