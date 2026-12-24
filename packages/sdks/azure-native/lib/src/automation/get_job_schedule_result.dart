// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runbook_association_property_response.dart';
import 'schedule_association_property_response.dart';
import 'system_data_response.dart';

/// Result data returned by getJobSchedule.
class const GetJobScheduleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets or sets the id of job schedule.
  final String? jobScheduleId,

  /// The name of the resource
  final String? name,

  /// Gets or sets the parameters of the job schedule.
  final Map<String, String>? parameters,

  /// Gets or sets the hybrid worker group that the scheduled job should run on.
  final String? runOn,

  /// Gets or sets the runbook.
  final RunbookAssociationPropertyResponse? runbook,

  /// Gets or sets the schedule.
  final ScheduleAssociationPropertyResponse? schedule,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'jobScheduleId': ?jobScheduleId,
      'name': ?name,
      'parameters': ?parameters,
      'runOn': ?runOn,
      'runbook': ?runbook?.toMap(),
      'schedule': ?schedule?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jobScheduleId: pulumi.decodeOptional(
        map['jobScheduleId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      runOn: pulumi.decodeOptional(map['runOn'], pulumi.decodeString),
      runbook: pulumi.decodeNullableObject(
        map['runbook'],
        RunbookAssociationPropertyResponse.fromMap,
      ),
      schedule: pulumi.decodeNullableObject(
        map['schedule'],
        ScheduleAssociationPropertyResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
