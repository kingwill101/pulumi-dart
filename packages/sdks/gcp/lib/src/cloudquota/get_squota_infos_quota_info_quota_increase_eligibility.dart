// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSQuotaInfosQuotaInfoQuotaIncreaseEligibility({
  /// The enumeration of reasons when it is ineligible to request increase adjustment.
  required final pulumi.Input<String> ineligibilityReason,

  /// Whether a higher quota value can be requested for the quota.
  required final pulumi.Input<bool> isEligible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ineligibilityReason': ineligibilityReason,
      'isEligible': isEligible,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ineligibilityReason: pulumi.decodeInput(
        map['ineligibilityReason'],
        pulumi.decodeString,
      ),
      isEligible: pulumi.decodeInput(map['isEligible'], pulumi.decodeBool),
    );
  }
}
