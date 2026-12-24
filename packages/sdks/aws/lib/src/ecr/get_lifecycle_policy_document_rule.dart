// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_lifecycle_policy_document_rule_action.dart';
import 'get_lifecycle_policy_document_rule_selection.dart';

class const GetLifecyclePolicyDocumentRule({
  /// Specifies the action to take.
  final pulumi.Input<GetLifecyclePolicyDocumentRuleAction?>? action,

  /// Describes the purpose of a rule within a lifecycle policy.
  final pulumi.Input<String?>? description,

  /// Sets the order in which rules are evaluated, lowest to highest. When you add rules to a lifecycle policy, you must give them each a unique value for `priority`. Values do not need to be sequential across rules in a policy. A rule with a `tagStatus` value of `any` must have the highest value for `priority` and be evaluated last.
  required final pulumi.Input<int> priority,

  /// Collects parameters describing the selection criteria for the ECR lifecycle policy:
  required final pulumi.Input<GetLifecyclePolicyDocumentRuleSelection>
  selection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            GetLifecyclePolicyDocumentRuleAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'description': ?description,
      'priority': priority,
      'selection':
          pulumi.Input.mapInputValue<
            GetLifecyclePolicyDocumentRuleSelection,
            Map<String, dynamic>
          >(selection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        GetLifecyclePolicyDocumentRuleAction.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      selection: pulumi.decodeObjectInput(
        map['selection'],
        GetLifecyclePolicyDocumentRuleSelection.fromMap,
      ),
    );
  }
}
