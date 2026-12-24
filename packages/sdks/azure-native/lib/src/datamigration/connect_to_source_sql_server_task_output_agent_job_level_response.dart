// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_eligibility_info_response.dart';
import 'reportable_exception_response.dart';

/// Agent Job level output for the task that validates connection to SQL Server and also validates source server requirements
class const ConnectToSourceSqlServerTaskOutputAgentJobLevelResponse({
  /// Result identifier
  required final pulumi.Input<String> id,

  /// The state of the original Agent Job.
  required final pulumi.Input<bool> isEnabled,

  /// The type of Agent Job.
  required final pulumi.Input<String> jobCategory,

  /// The owner of the Agent Job
  required final pulumi.Input<String> jobOwner,

  /// UTC Date and time when the Agent Job was last executed.
  required final pulumi.Input<String> lastExecutedOn,

  /// Information about eligibility of agent job for migration.
  required final pulumi.Input<MigrationEligibilityInfoResponse>
  migrationEligibility,

  /// Agent Job name
  required final pulumi.Input<String> name,

  /// Type of result - database level or task level
  /// Expected value is 'AgentJobLevelOutput'.
  required final pulumi.Input<String> resultType,

  /// Validation errors
  required final pulumi.Input<List<ReportableExceptionResponse>>
  validationErrors,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'isEnabled': isEnabled,
      'jobCategory': jobCategory,
      'jobOwner': jobOwner,
      'lastExecutedOn': lastExecutedOn,
      'migrationEligibility':
          pulumi.Input.mapInputValue<
            MigrationEligibilityInfoResponse,
            Map<String, dynamic>
          >(migrationEligibility, (value) => value.toMap()),
      'name': name,
      'resultType': resultType,
      'validationErrors':
          pulumi.Input.mapInputValue<
            List<ReportableExceptionResponse>,
            List<Map<String, dynamic>>
          >(
            validationErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ReportableExceptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      jobCategory: pulumi.decodeInput(map['jobCategory'], pulumi.decodeString),
      jobOwner: pulumi.decodeInput(map['jobOwner'], pulumi.decodeString),
      lastExecutedOn: pulumi.decodeInput(
        map['lastExecutedOn'],
        pulumi.decodeString,
      ),
      migrationEligibility: pulumi.decodeObjectInput(
        map['migrationEligibility'],
        MigrationEligibilityInfoResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resultType: pulumi.decodeInput(map['resultType'], pulumi.decodeString),
      validationErrors: pulumi.decodeInput(
        map['validationErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ReportableExceptionResponse.fromMap),
      ),
    );
  }
}
