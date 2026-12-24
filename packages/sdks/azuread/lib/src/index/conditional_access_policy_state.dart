// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditional_access_policy_conditions.dart';
import 'conditional_access_policy_grant_controls.dart';
import 'conditional_access_policy_session_controls.dart';

/// Input properties used for looking up and filtering ConditionalAccessPolicy resources.
class const ConditionalAccessPolicyState({
  /// A `conditions` block as documented below, which specifies the rules that must be met for the policy to apply.
  final pulumi.Input<ConditionalAccessPolicyConditions?>? conditions,

  /// The friendly name for this Conditional Access Policy.
  final pulumi.Input<String?>? displayName,

  /// A `grantControls` block as documented below, which specifies the grant controls that must be fulfilled to pass the policy.
  final pulumi.Input<ConditionalAccessPolicyGrantControls?>? grantControls,

  /// The object ID of the policy
  final pulumi.Input<String?>? objectId,

  /// A `sessionControls` block as documented below, which specifies the session controls that are enforced after sign-in.
  ///
  /// &gt; Note: At least one of `grantControls` and/or `sessionControls` blocks must be specified.
  final pulumi.Input<ConditionalAccessPolicySessionControls?>? sessionControls,

  /// Specifies the state of the policy object. Possible values are: `enabled`, `disabled` and `enabledForReportingButNotEnforced`
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyConditions,
            Map<String, dynamic>
          >(conditions, (value) => value.toMap()),
      'displayName': ?displayName,
      'grantControls':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicyGrantControls,
            Map<String, dynamic>
          >(grantControls, (value) => value.toMap()),
      'objectId': ?objectId,
      'sessionControls':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionalAccessPolicySessionControls,
            Map<String, dynamic>
          >(sessionControls, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalObjectInput(
        map['conditions'],
        ConditionalAccessPolicyConditions.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      grantControls: pulumi.decodeOptionalObjectInput(
        map['grantControls'],
        ConditionalAccessPolicyGrantControls.fromMap,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      sessionControls: pulumi.decodeOptionalObjectInput(
        map['sessionControls'],
        ConditionalAccessPolicySessionControls.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
