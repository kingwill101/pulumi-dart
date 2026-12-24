// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'eligible_role_assignment_schedule.dart';
import 'eligible_role_assignment_ticket.dart';

/// {@template pulumi_pim_eligible_role_assignment_eligible_role_assignment_args_doc}
/// The set of arguments for EligibleRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_pim_eligible_role_assignment_eligible_role_assignment_args_doc}
class const EligibleRoleAssignmentArgs({
  /// The condition that limits the resources that the role can be assigned to. See the [official conditions documentation](https://learn.microsoft.com/en-us/azure/role-based-access-control/conditions-overview#what-are-role-assignment-conditions) for details. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? condition,

  /// The version of the condition. Supported values include `2.0`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `conditionVersion` is required when specifying `condition` and vice versa.
  final pulumi.Input<String?>? conditionVersion,

  /// The justification of the role assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? justification,

  /// Object ID of the principal for this eligible role assignment. Changing this forces a new resource to be created.
  required final pulumi.Input<String> principalId,

  /// The role definition ID for this eligible role assignment. Changing this forces a new resource to be created.
  required final pulumi.Input<String> roleDefinitionId,

  /// A `schedule` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<EligibleRoleAssignmentSchedule?>? schedule,

  /// The scope for this eligible role assignment, should be a valid resource ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scope,

  /// A `ticket` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<EligibleRoleAssignmentTicket?>? ticket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'conditionVersion': ?conditionVersion,
      'justification': ?justification,
      'principalId': principalId,
      'roleDefinitionId': roleDefinitionId,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            EligibleRoleAssignmentSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'scope': scope,
      'ticket':
          ?pulumi.Input.mapOptionalInputValue<
            EligibleRoleAssignmentTicket,
            Map<String, dynamic>
          >(ticket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      conditionVersion: pulumi.decodeOptionalInput(
        map['conditionVersion'],
        pulumi.decodeString,
      ),
      justification: pulumi.decodeOptionalInput(
        map['justification'],
        pulumi.decodeString,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      roleDefinitionId: pulumi.decodeInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        EligibleRoleAssignmentSchedule.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      ticket: pulumi.decodeOptionalObjectInput(
        map['ticket'],
        EligibleRoleAssignmentTicket.fromMap,
      ),
    );
  }
}
