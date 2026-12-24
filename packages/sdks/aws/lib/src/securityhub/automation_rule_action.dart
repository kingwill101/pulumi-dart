// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_action_finding_fields_update.dart';

class const AutomationRuleAction({
  /// A block that specifies that the automation rule action is an update to a finding field.  Documented below.
  final pulumi.Input<AutomationRuleActionFindingFieldsUpdate?>?
  findingFieldsUpdate,

  /// Specifies that the rule action should update the `Types` finding field. The `Types` finding field classifies findings in the format of namespace/category/classifier.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'findingFieldsUpdate':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleActionFindingFieldsUpdate,
            Map<String, dynamic>
          >(findingFieldsUpdate, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      findingFieldsUpdate: pulumi.decodeOptionalObjectInput(
        map['findingFieldsUpdate'],
        AutomationRuleActionFindingFieldsUpdate.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
