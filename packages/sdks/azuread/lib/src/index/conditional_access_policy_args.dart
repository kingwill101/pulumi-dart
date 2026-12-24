// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_access_policy_conditions.dart';
import 'conditional_access_policy_grant_controls.dart';
import 'conditional_access_policy_session_controls.dart';

/// {@template pulumi_index_conditional_access_policy_conditional_access_policy_args_doc}
/// The set of arguments for ConditionalAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_conditional_access_policy_conditional_access_policy_args_doc}
class const ConditionalAccessPolicyArgs({
  /// A `conditions` block as documented below, which specifies the rules that must be met for the policy to apply.
  required final pulumi.Input<ConditionalAccessPolicyConditions> conditions,

  /// The friendly name for this Conditional Access Policy.
  required final pulumi.Input<String> displayName,

  /// A `grantControls` block as documented below, which specifies the grant controls that must be fulfilled to pass the policy.
  final pulumi.Input<ConditionalAccessPolicyGrantControls?>? grantControls,

  /// A `sessionControls` block as documented below, which specifies the session controls that are enforced after sign-in.
  ///
  /// &gt; Note: At least one of `grantControls` and/or `sessionControls` blocks must be specified.
  final pulumi.Input<ConditionalAccessPolicySessionControls?>? sessionControls,

  /// Specifies the state of the policy object. Possible values are: `enabled`, `disabled` and `enabledForReportingButNotEnforced`
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            ConditionalAccessPolicyConditions,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'displayName': displayName,
      'grantControls':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyGrantControls,
            Map<String, dynamic>
          >(grantControls, (value) => value.toMap()),
      'sessionControls':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicySessionControls,
            Map<String, dynamic>
          >(sessionControls, (value) => value.toMap()),
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeObjectInput(
        map['conditions'],
        ConditionalAccessPolicyConditions.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      grantControls: pulumi.decodeOptionalObjectInput(
        map['grantControls'],
        ConditionalAccessPolicyGrantControls.fromMap,
      ),
      sessionControls: pulumi.decodeOptionalObjectInput(
        map['sessionControls'],
        ConditionalAccessPolicySessionControls.fromMap,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
