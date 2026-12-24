// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyAssociationResponseComputeBeta({
  /// The resource that the security policy is attached to.
  required final pulumi.Input<String> attachmentId,

  /// The display name of the security policy of the association.
  required final pulumi.Input<String> displayName,

  /// The name for an association.
  required final pulumi.Input<String> name,

  /// The security policy ID of the association.
  required final pulumi.Input<String> securityPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': attachmentId,
      'displayName': displayName,
      'name': name,
      'securityPolicyId': securityPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      securityPolicyId: pulumi.decodeInput(
        map['securityPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
