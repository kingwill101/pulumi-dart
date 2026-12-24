// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustCasbPolicyActionsRemediationType({
  /// The ID of the remediation type to execute.
  required final pulumi.Input<String> remediationTypeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'remediationTypeId': remediationTypeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remediationTypeId: pulumi.decodeInput(
        map['remediationTypeId'],
        pulumi.decodeString,
      ),
    );
  }
}
