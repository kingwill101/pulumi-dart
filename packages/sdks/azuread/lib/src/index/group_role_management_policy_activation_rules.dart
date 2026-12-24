// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_role_management_policy_activation_rules_approval_stage.dart';

class const GroupRoleManagementPolicyActivationRules({
  /// An `approvalStage` block as defined below.
  final pulumi.Input<GroupRoleManagementPolicyActivationRulesApprovalStage?>?
  approvalStage,

  /// The maximum length of time an activated role can be valid, in an ISO8601 Duration format (e.g. `PT8H`). Valid range is `PT30M` to `PT23H30M`, in 30 minute increments, or `PT1D`.
  final pulumi.Input<String?>? maximumDuration,

  /// Is approval required for activation. If `true` an `approvalStage` block must be provided.
  final pulumi.Input<bool?>? requireApproval,

  /// Is a justification required during activation of the role.
  final pulumi.Input<bool?>? requireJustification,

  /// Is multi-factor authentication required to activate the role. Conflicts with `requiredConditionalAccessAuthenticationContext`.
  final pulumi.Input<bool?>? requireMultifactorAuthentication,

  /// Is ticket information required during activation of the role.
  final pulumi.Input<bool?>? requireTicketInfo,

  /// The Entra ID Conditional Access context that must be present for activation (e.g `c1`). Conflicts with `requireMultifactorAuthentication`.
  final pulumi.Input<String?>? requiredConditionalAccessAuthenticationContext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalStage':
          ?pulumi.Input.mapOptionalInputValue<
            GroupRoleManagementPolicyActivationRulesApprovalStage,
            Map<String, dynamic>
          >(approvalStage, (value) => value.toMap()),
      'maximumDuration': ?maximumDuration,
      'requireApproval': ?requireApproval,
      'requireJustification': ?requireJustification,
      'requireMultifactorAuthentication': ?requireMultifactorAuthentication,
      'requireTicketInfo': ?requireTicketInfo,
      'requiredConditionalAccessAuthenticationContext':
          ?requiredConditionalAccessAuthenticationContext,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalStage: pulumi.decodeOptionalObjectInput(
        map['approvalStage'],
        GroupRoleManagementPolicyActivationRulesApprovalStage.fromMap,
      ),
      maximumDuration: pulumi.decodeOptionalInput(
        map['maximumDuration'],
        pulumi.decodeString,
      ),
      requireApproval: pulumi.decodeOptionalInput(
        map['requireApproval'],
        pulumi.decodeBool,
      ),
      requireJustification: pulumi.decodeOptionalInput(
        map['requireJustification'],
        pulumi.decodeBool,
      ),
      requireMultifactorAuthentication: pulumi.decodeOptionalInput(
        map['requireMultifactorAuthentication'],
        pulumi.decodeBool,
      ),
      requireTicketInfo: pulumi.decodeOptionalInput(
        map['requireTicketInfo'],
        pulumi.decodeBool,
      ),
      requiredConditionalAccessAuthenticationContext: pulumi
          .decodeOptionalInput(
            map['requiredConditionalAccessAuthenticationContext'],
            pulumi.decodeString,
          ),
    );
  }
}
