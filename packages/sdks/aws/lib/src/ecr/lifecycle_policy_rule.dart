// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_action.dart';
import 'lifecycle_policy_selection.dart';

/// Represents a rule in an ECR lifecycle policy.
class const LifecyclePolicyRule({
  /// The action to take when the rule is triggered.
  required final pulumi.Input<LifecyclePolicyAction> action,

  /// A description of the rule.
  final pulumi.Input<String?>? description,

  /// The priority of the rule, must be unique within the policy.
  required final pulumi.Input<int> rulePriority,

  /// The selection criteria for the rule.
  required final pulumi.Input<LifecyclePolicySelection> selection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            LifecyclePolicyAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'description': ?description,
      'rulePriority': rulePriority,
      'selection':
          pulumi.Input.mapInputValue<
            LifecyclePolicySelection,
            Map<String, dynamic>
          >(selection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        LifecyclePolicyAction.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      rulePriority: pulumi.decodeInput(map['rulePriority'], pulumi.decodeInt),
      selection: pulumi.decodeObjectInput(
        map['selection'],
        LifecyclePolicySelection.fromMap,
      ),
    );
  }
}
