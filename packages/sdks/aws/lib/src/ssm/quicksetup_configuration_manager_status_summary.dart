// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QuicksetupConfigurationManagerStatusSummary({
  /// Current status.
  required final pulumi.Input<String> status,

  /// When applicable, returns an informational message relevant to the current status and status type of the status summary object.
  required final pulumi.Input<String> statusMessage,

  /// Type of a status summary.
  required final pulumi.Input<String> statusType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'statusMessage': statusMessage,
      'statusType': statusType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      statusType: pulumi.decodeInput(map['statusType'], pulumi.decodeString),
    );
  }
}
