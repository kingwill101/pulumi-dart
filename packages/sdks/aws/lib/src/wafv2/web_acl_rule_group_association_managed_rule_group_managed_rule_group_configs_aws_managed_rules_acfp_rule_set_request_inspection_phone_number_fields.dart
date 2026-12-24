// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleGroupAssociationManagedRuleGroupManagedRuleGroupConfigsAwsManagedRulesAcfpRuleSetRequestInspectionPhoneNumberFields({
  /// Names of the phone number fields.
  required final pulumi.Input<List<String>> identifiers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identifiers': identifiers};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifiers: pulumi.decodeInput(
        map['identifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
