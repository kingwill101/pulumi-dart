// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_role_assignment_schedule.dart';
import 'active_role_assignment_ticket.dart';

/// {@template pulumi_pim_active_role_assignment_active_role_assignment_args_doc}
/// The set of arguments for ActiveRoleAssignment.
/// {@endtemplate}
/// {@macro pulumi_pim_active_role_assignment_active_role_assignment_args_doc}
class const ActiveRoleAssignmentArgs({
  /// The justification for the role assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? justification,

  /// Object ID of the principal for this role assignment. Changing this forces a new resource to be created.
  required final pulumi.Input<String> principalId,

  /// The role definition ID for this role assignment. Changing this forces a new resource to be created.
  required final pulumi.Input<String> roleDefinitionId,

  /// A `schedule` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ActiveRoleAssignmentSchedule?>? schedule,

  /// The scope for this role assignment, should be a valid resource ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scope,

  /// A `ticket` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ActiveRoleAssignmentTicket?>? ticket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'justification': ?justification,
      'principalId': principalId,
      'roleDefinitionId': roleDefinitionId,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveRoleAssignmentSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'scope': scope,
      'ticket':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveRoleAssignmentTicket,
            Map<String, dynamic>
          >(ticket, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        ActiveRoleAssignmentSchedule.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      ticket: pulumi.decodeOptionalObjectInput(
        map['ticket'],
        ActiveRoleAssignmentTicket.fromMap,
      ),
    );
  }
}
