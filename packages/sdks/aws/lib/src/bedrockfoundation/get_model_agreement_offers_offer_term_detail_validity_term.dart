// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetModelAgreementOffersOfferTermDetailValidityTerm({
  /// Duration of the agreement.
  required final pulumi.Input<String> agreementDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'agreementDuration': agreementDuration};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreementDuration: pulumi.decodeInput(
        map['agreementDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
