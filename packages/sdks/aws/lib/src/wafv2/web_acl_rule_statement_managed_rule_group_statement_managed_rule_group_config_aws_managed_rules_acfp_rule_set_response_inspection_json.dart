// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementManagedRuleGroupConfigAwsManagedRulesAcfpRuleSetResponseInspectionJson({
  required final pulumi.Input<List<String>> failureValues,
  required final pulumi.Input<String> identifier,
  required final pulumi.Input<List<String>> successValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureValues': failureValues,
      'identifier': identifier,
      'successValues': successValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureValues: pulumi.decodeInput(
        map['failureValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
      successValues: pulumi.decodeInput(
        map['successValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
