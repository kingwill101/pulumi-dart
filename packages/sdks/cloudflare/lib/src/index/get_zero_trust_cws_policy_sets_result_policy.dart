// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsPolicySetsResultPolicy({
  /// Whether this policy should enforce when it matches. False keeps the policy attached for non-enforcing evaluation.
  required final pulumi.Input<bool> enforce,

  /// ID of the member policy
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enforce': enforce, 'policyId': policyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforce: pulumi.decodeInput(map['enforce'], pulumi.decodeBool),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
