// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCasbPoliciesResultActionsRemediationType({
  /// Display name/label of the remediation type.
  required final pulumi.Input<String> displayName,

  /// The system name of the remediation type.
  required final pulumi.Input<String> remediationType,

  /// Unique identifier for the remediation type.
  required final pulumi.Input<String> remediationTypeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'remediationType': remediationType,
      'remediationTypeId': remediationTypeId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      remediationType: pulumi.decodeInput(
        map['remediationType'],
        pulumi.decodeString,
      ),
      remediationTypeId: pulumi.decodeInput(
        map['remediationTypeId'],
        pulumi.decodeString,
      ),
    );
  }
}
