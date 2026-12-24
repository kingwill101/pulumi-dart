// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_management_policy_activation_rule_approval_stage.dart';

class const GetRoleManagementPolicyActivationRule({
  /// An `approvalStage` block as defined below.
  required final pulumi.Input<
    List<GetRoleManagementPolicyActivationRuleApprovalStage>
  >
  approvalStages,

  /// (String) The maximum length of time an activated role can be valid, in an ISO8601 Duration format.
  required final pulumi.Input<String> maximumDuration,

  /// (Boolean) Is approval required for activation.
  required final pulumi.Input<bool> requireApproval,

  /// (Boolean) Is a justification required to create new assignments.
  required final pulumi.Input<bool> requireJustification,

  /// (Boolean) Is multi-factor authentication required to create new assignments.
  required final pulumi.Input<bool> requireMultifactorAuthentication,

  /// (Boolean) Is ticket information required to create new assignments.
  required final pulumi.Input<bool> requireTicketInfo,

  /// (String) The Entra ID Conditional Access context that must be present for activation.
  required final pulumi.Input<String>
  requiredConditionalAccessAuthenticationContext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalStages':
          pulumi.Input.mapInputValue<
            List<GetRoleManagementPolicyActivationRuleApprovalStage>,
            List<Map<String, dynamic>>
          >(
            approvalStages,
            (value) =>
                pulumi.Input.encodeList<
                  GetRoleManagementPolicyActivationRuleApprovalStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maximumDuration': maximumDuration,
      'requireApproval': requireApproval,
      'requireJustification': requireJustification,
      'requireMultifactorAuthentication': requireMultifactorAuthentication,
      'requireTicketInfo': requireTicketInfo,
      'requiredConditionalAccessAuthenticationContext':
          requiredConditionalAccessAuthenticationContext,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalStages: pulumi.decodeInput(
        map['approvalStages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoleManagementPolicyActivationRuleApprovalStage.fromMap,
        ),
      ),
      maximumDuration: pulumi.decodeInput(
        map['maximumDuration'],
        pulumi.decodeString,
      ),
      requireApproval: pulumi.decodeInput(
        map['requireApproval'],
        pulumi.decodeBool,
      ),
      requireJustification: pulumi.decodeInput(
        map['requireJustification'],
        pulumi.decodeBool,
      ),
      requireMultifactorAuthentication: pulumi.decodeInput(
        map['requireMultifactorAuthentication'],
        pulumi.decodeBool,
      ),
      requireTicketInfo: pulumi.decodeInput(
        map['requireTicketInfo'],
        pulumi.decodeBool,
      ),
      requiredConditionalAccessAuthenticationContext: pulumi.decodeInput(
        map['requiredConditionalAccessAuthenticationContext'],
        pulumi.decodeString,
      ),
    );
  }
}
