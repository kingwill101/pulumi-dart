// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionEmailField({
  /// Name of the field in the request payload that contains your customer's email.
  required final pulumi.Input<String> identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identifier': identifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
    );
  }
}
