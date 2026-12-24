// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetResponseInspectionBodyContains({
  /// Strings in the body of the response that indicate a failed login attempt.
  required final pulumi.Input<List<String>> failureStrings,

  /// Strings in the body of the response that indicate a successful login attempt.
  required final pulumi.Input<List<String>> successStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureStrings': failureStrings,
      'successStrings': successStrings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureStrings: pulumi.decodeInput(
        map['failureStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      successStrings: pulumi.decodeInput(
        map['successStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
