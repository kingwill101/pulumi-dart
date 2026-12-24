// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_rule_target_response.dart';
import 'user_set_response.dart';

/// The role management policy expiration rule.
class const RoleManagementPolicyExpirationRuleResponse({
  /// The members not restricted by expiration rule.
  final pulumi.Input<List<UserSetResponse>?>? exceptionMembers,

  /// The id of the rule.
  final pulumi.Input<String?>? id,

  /// The value indicating whether expiration is required.
  final pulumi.Input<bool?>? isExpirationRequired,

  /// The maximum duration of expiration in timespan.
  final pulumi.Input<String?>? maximumDuration,

  /// The type of rule
  /// Expected value is 'RoleManagementPolicyExpirationRule'.
  required final pulumi.Input<String> ruleType,

  /// The target of the current rule.
  final pulumi.Input<RoleManagementPolicyRuleTargetResponse?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exceptionMembers':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserSetResponse>,
            List<Map<String, dynamic>>
          >(
            exceptionMembers,
            (value) =>
                pulumi.Input.encodeList<UserSetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'isExpirationRequired': ?isExpirationRequired,
      'maximumDuration': ?maximumDuration,
      'ruleType': ruleType,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyRuleTargetResponse,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exceptionMembers: pulumi.decodeOptionalInput(
        map['exceptionMembers'],
        (value) => pulumi.decodeObjectList(value, UserSetResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isExpirationRequired: pulumi.decodeOptionalInput(
        map['isExpirationRequired'],
        pulumi.decodeBool,
      ),
      maximumDuration: pulumi.decodeOptionalInput(
        map['maximumDuration'],
        pulumi.decodeString,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        RoleManagementPolicyRuleTargetResponse.fromMap,
      ),
    );
  }
}
