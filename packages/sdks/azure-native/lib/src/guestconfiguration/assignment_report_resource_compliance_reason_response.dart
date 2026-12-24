// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reason and code for the compliance of the guest configuration assignment resource.
class const AssignmentReportResourceComplianceReasonResponse({
  /// Code for the compliance of the guest configuration assignment resource.
  required final pulumi.Input<String> code,

  /// Reason for the compliance of the guest configuration assignment resource.
  required final pulumi.Input<String> phrase,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'phrase': phrase};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      phrase: pulumi.decodeInput(map['phrase'], pulumi.decodeString),
    );
  }
}
