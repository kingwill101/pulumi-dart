// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetResponseInspectionHeader({
  /// Values in the response header with the specified name that indicate a failed login attempt.
  required final pulumi.Input<List<String>> failureValues,

  /// Name of the header to match against. The name must be an exact match, including case.
  required final pulumi.Input<String> name,

  /// Values in the response header with the specified name that indicate a successful login attempt.
  required final pulumi.Input<List<String>> successValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureValues': failureValues,
      'name': name,
      'successValues': successValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureValues: pulumi.decodeInput(
        map['failureValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      successValues: pulumi.decodeInput(
        map['successValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
