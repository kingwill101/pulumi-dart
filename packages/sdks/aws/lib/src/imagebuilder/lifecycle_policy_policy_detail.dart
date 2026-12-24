// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_detail_action.dart';
import 'lifecycle_policy_policy_detail_exclusion_rules.dart';
import 'lifecycle_policy_policy_detail_filter.dart';

class const LifecyclePolicyPolicyDetail({
  /// Configuration details for the policy action.
  required final pulumi.Input<LifecyclePolicyPolicyDetailAction> action,

  /// Additional rules to specify resources that should be exempt from policy actions.
  final pulumi.Input<LifecyclePolicyPolicyDetailExclusionRules?>?
  exclusionRules,

  /// Specifies the resources that the lifecycle policy applies to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<LifecyclePolicyPolicyDetailFilter> filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            LifecyclePolicyPolicyDetailAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'exclusionRules':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailExclusionRules,
            Map<String, dynamic>
          >(exclusionRules, (value) => value.toMap()),
      'filter':
          pulumi.Input.mapInputValue<
            LifecyclePolicyPolicyDetailFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        LifecyclePolicyPolicyDetailAction.fromMap,
      ),
      exclusionRules: pulumi.decodeOptionalObjectInput(
        map['exclusionRules'],
        LifecyclePolicyPolicyDetailExclusionRules.fromMap,
      ),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        LifecyclePolicyPolicyDetailFilter.fromMap,
      ),
    );
  }
}
