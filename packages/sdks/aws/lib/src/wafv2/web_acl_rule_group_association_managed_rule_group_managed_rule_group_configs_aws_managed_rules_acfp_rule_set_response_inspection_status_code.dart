// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetResponseInspectionStatusCode({
  /// Status codes in the response that indicate a failed login attempt.
  required final pulumi.Input<List<int>> failureCodes,

  /// Status codes in the response that indicate a successful login attempt.
  required final pulumi.Input<List<int>> successCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureCodes': failureCodes,
      'successCodes': successCodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureCodes: pulumi.decodeInput(
        map['failureCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      successCodes: pulumi.decodeInput(
        map['successCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
