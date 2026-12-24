// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_activation_rules_approval_stage.dart';

class const RoleManagementPolicyActivationRules({
  /// An `approvalStage` block as defined below.
  final pulumi.Input<RoleManagementPolicyActivationRulesApprovalStage?>?
  approvalStage,

  /// The maximum length of time an activated role can be valid, in an ISO8601 Duration format (e.g. `PT8H`). Valid range is `PT30M` to `PT23H30M`, in 30 minute increments, or `PT1D`. Possible values are `PT30M`, `PT1H`, `PT1H30M`, `PT2H`, `PT2H30M`, `PT3H`, `PT3H30M`, `PT4H`, `PT4H30M`, `PT5H`, `PT5H30M`, `PT6H`, `PT6H30M`, `PT7H`, `PT7H30M`, `PT8H`, `PT8H30M`, `PT9H`, `PT9H30M`, `PT10H`, `PT10H30M`, `PT11H`, `PT11H30M`, `PT12H`, `PT12H30M`, `PT13H`, `PT13H30M`, `PT14H`, `PT14H30M`, `PT15H`, `PT15H30M`, `PT16H`, `PT16H30M`, `PT17H`, `PT17H30M`, `PT18H`, `PT18H30M`, `PT19H`, `PT19H30M`, `PT20H`, `PT20H30M`, `PT21H`, `PT21H30M`, `PT22H`, `PT22H30M`, `PT23H`, `PT23H30M` and `P1D`.
  final pulumi.Input<String?>? maximumDuration,

  /// Is approval required for activation. If `true` an `approvalStage` block must be provided.
  final pulumi.Input<bool?>? requireApproval,

  /// Is a justification required during activation of the role.
  final pulumi.Input<bool?>? requireJustification,

  /// Is multi-factor authentication required to activate the role. Conflicts with `requiredConditionalAccessAuthenticationContext`.
  final pulumi.Input<bool?>? requireMultifactorAuthentication,

  /// Is ticket information requrired during activation of the role.
  final pulumi.Input<bool?>? requireTicketInfo,

  /// The Entra ID Conditional Access context that must be present for activation. Conflicts with `requireMultifactorAuthentication`.
  final pulumi.Input<String?>? requiredConditionalAccessAuthenticationContext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalStage':
          ?pulumi.Input.mapOptionalInputValue<
            RoleManagementPolicyActivationRulesApprovalStage,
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
        RoleManagementPolicyActivationRulesApprovalStage.fromMap,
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
