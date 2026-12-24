// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Approver Metadata for approvals request.
class const MandatoryApproverResponse({
  /// EntraId of the approver
  required final pulumi.Input<String> approverEntraId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'approverEntraId': approverEntraId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approverEntraId: pulumi.decodeInput(
        map['approverEntraId'],
        pulumi.decodeString,
      ),
    );
  }
}
