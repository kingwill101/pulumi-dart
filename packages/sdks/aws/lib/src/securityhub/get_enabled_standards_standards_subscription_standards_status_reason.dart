// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEnabledStandardsStandardsSubscriptionStandardsStatusReason({
  /// Reason code that represents the reason for the current status of a standard subscription. Valid values: `NO_AVAILABLE_CONFIGURATION_RECORDER`, `MAXIMUM_NUMBER_OF_CONFIG_RULES_EXCEEDED`, `INTERNAL_ERROR`.
  required final pulumi.Input<String> statusReasonCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'statusReasonCode': statusReasonCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusReasonCode: pulumi.decodeInput(
        map['statusReasonCode'],
        pulumi.decodeString,
      ),
    );
  }
}
