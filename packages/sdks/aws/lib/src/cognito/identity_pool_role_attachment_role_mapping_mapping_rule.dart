// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IdentityPoolRoleAttachmentRoleMappingMappingRule({
  /// The claim name that must be present in the token, for example, "isAdmin" or "paid".
  required final pulumi.Input<String> claim,

  /// The match condition that specifies how closely the claim value in the IdP token must match Value.
  required final pulumi.Input<String> matchType,

  /// The role ARN.
  required final pulumi.Input<String> roleArn,

  /// A brief string that the claim must match, for example, "paid" or "yes".
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claim': claim,
      'matchType': matchType,
      'roleArn': roleArn,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claim: pulumi.decodeInput(map['claim'], pulumi.decodeString),
      matchType: pulumi.decodeInput(map['matchType'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
