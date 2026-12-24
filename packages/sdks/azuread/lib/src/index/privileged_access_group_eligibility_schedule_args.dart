// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_privileged_access_group_eligibility_schedule_privileged_access_group_eligibility_schedule_args_doc}
/// The set of arguments for PrivilegedAccessGroupEligibilitySchedule.
/// {@endtemplate}
/// {@macro pulumi_index_privileged_access_group_eligibility_schedule_privileged_access_group_eligibility_schedule_args_doc}
class const PrivilegedAccessGroupEligibilityScheduleArgs({
  /// The type of assignment to the group. Can be either `member` or `owner`.
  required final pulumi.Input<String> assignmentType,

  /// The duration that this assignment is valid for, formatted as an ISO8601 duration (e.g. P30D for 30 days, PT3H for three hours).
  final pulumi.Input<String?>? duration,

  /// The date that this assignment expires, formatted as an RFC3339 date string (e.g. 2018-01-01T01:02:03Z).
  final pulumi.Input<String?>? expirationDate,

  /// The Object ID of the Azure AD group to which the principal will be assigned.
  required final pulumi.Input<String> groupId,

  /// The justification for this assignment. May be required by the role policy.
  final pulumi.Input<String?>? justification,

  /// Is this assignment permanently valid.
  ///
  /// At least one of `expirationDate`, `duration`, or `permanentAssignment` must be supplied. The role policy may limit the maximum duration which can be supplied.
  final pulumi.Input<bool?>? permanentAssignment,

  /// The Object ID of the principal to be assigned to the above group. Can be either a user or a group.
  required final pulumi.Input<String> principalId,

  /// The date from which this assignment is valid, formatted as an RFC3339 date string (e.g. 2018-01-01T01:02:03Z). If not provided, the assignment is immediately valid.
  final pulumi.Input<String?>? startDate,

  /// The ticket number in the ticket system approving this assignment. May be required by the role policy.
  final pulumi.Input<String?>? ticketNumber,

  /// The ticket system containing the ticket number approving this assignment. May be required by the role policy.
  final pulumi.Input<String?>? ticketSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentType': assignmentType,
      'duration': ?duration,
      'expirationDate': ?expirationDate,
      'groupId': groupId,
      'justification': ?justification,
      'permanentAssignment': ?permanentAssignment,
      'principalId': principalId,
      'startDate': ?startDate,
      'ticketNumber': ?ticketNumber,
      'ticketSystem': ?ticketSystem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentType: pulumi.decodeInput(
        map['assignmentType'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      justification: pulumi.decodeOptionalInput(
        map['justification'],
        pulumi.decodeString,
      ),
      permanentAssignment: pulumi.decodeOptionalInput(
        map['permanentAssignment'],
        pulumi.decodeBool,
      ),
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      ticketNumber: pulumi.decodeOptionalInput(
        map['ticketNumber'],
        pulumi.decodeString,
      ),
      ticketSystem: pulumi.decodeOptionalInput(
        map['ticketSystem'],
        pulumi.decodeString,
      ),
    );
  }
}
