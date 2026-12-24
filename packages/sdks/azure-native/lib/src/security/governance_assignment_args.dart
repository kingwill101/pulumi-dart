// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'governance_assignment_additional_data.dart';
import 'governance_email_notification.dart';
import 'remediation_eta.dart';

/// {@template pulumi_security_governance_assignment_args_doc}
/// The set of arguments for GovernanceAssignment.
/// {@endtemplate}
/// {@macro pulumi_security_governance_assignment_args_doc}
class const GovernanceAssignmentArgs({
  /// The additional data for the governance assignment - e.g. links to ticket (optional), see example
  final pulumi.Input<GovernanceAssignmentAdditionalData?>? additionalData,

  /// The assessment key of the governance assignment.
  required final pulumi.Input<String> assessmentName,

  /// The governance assignment key.
  final pulumi.Input<String?>? assignmentKey,

  /// The email notifications settings for the governance rule, states whether to disable notifications for mangers and owners
  final pulumi.Input<GovernanceEmailNotification?>? governanceEmailNotification,

  /// Defines whether there is a grace period on the governance assignment
  final pulumi.Input<bool?>? isGracePeriod,

  /// The Owner for the governance assignment - e.g. user@contoso.com - see example
  final pulumi.Input<String?>? owner,

  /// The remediation due-date - after this date Secure Score will be affected (in case of  active grace-period)
  required final pulumi.Input<String> remediationDueDate,

  /// The ETA (estimated time of arrival) for remediation (optional), see example
  final pulumi.Input<RemediationEta?>? remediationEta,

  /// The scope of the governance assignment.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData':
          ?pulumi.Input.mapOptionalInputValue<
            GovernanceAssignmentAdditionalData,
            Map<String, dynamic>
          >(additionalData, (value) => value.toMap()),
      'assessmentName': assessmentName,
      'assignmentKey': ?assignmentKey,
      'governanceEmailNotification':
          ?pulumi.Input.mapOptionalInputValue<
            GovernanceEmailNotification,
            Map<String, dynamic>
          >(governanceEmailNotification, (value) => value.toMap()),
      'isGracePeriod': ?isGracePeriod,
      'owner': ?owner,
      'remediationDueDate': remediationDueDate,
      'remediationEta':
          ?pulumi.Input.mapOptionalInputValue<
            RemediationEta,
            Map<String, dynamic>
          >(remediationEta, (value) => value.toMap()),
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeOptionalObjectInput(
        map['additionalData'],
        GovernanceAssignmentAdditionalData.fromMap,
      ),
      assessmentName: pulumi.decodeInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      assignmentKey: pulumi.decodeOptionalInput(
        map['assignmentKey'],
        pulumi.decodeString,
      ),
      governanceEmailNotification: pulumi.decodeOptionalObjectInput(
        map['governanceEmailNotification'],
        GovernanceEmailNotification.fromMap,
      ),
      isGracePeriod: pulumi.decodeOptionalInput(
        map['isGracePeriod'],
        pulumi.decodeBool,
      ),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      remediationDueDate: pulumi.decodeInput(
        map['remediationDueDate'],
        pulumi.decodeString,
      ),
      remediationEta: pulumi.decodeOptionalObjectInput(
        map['remediationEta'],
        RemediationEta.fromMap,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
