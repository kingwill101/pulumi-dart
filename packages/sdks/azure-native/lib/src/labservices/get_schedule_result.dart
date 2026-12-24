// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recurrence_pattern_response.dart';
import 'resource_operation_error_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSchedule.
class const GetScheduleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Notes for this schedule.
  final String? notes,

  /// Current provisioning state of the schedule.
  final String? provisioningState,

  /// The recurrence pattern of the scheduled actions.
  final RecurrencePatternResponse? recurrencePattern,

  /// Error details of last operation done on schedule.
  final ResourceOperationErrorResponse? resourceOperationError,

  /// When lab user virtual machines will be started. Timestamp offsets will be ignored and timeZoneId is used instead.
  final String? startAt,

  /// When lab user virtual machines will be stopped. Timestamp offsets will be ignored and timeZoneId is used instead.
  final String? stopAt,

  /// Metadata pertaining to creation and last modification of the schedule.
  final SystemDataResponse? systemData,

  /// The IANA timezone id for the schedule.
  final String? timeZoneId,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'notes': ?notes,
      'provisioningState': ?provisioningState,
      'recurrencePattern': ?recurrencePattern?.toMap(),
      'resourceOperationError': ?resourceOperationError?.toMap(),
      'startAt': ?startAt,
      'stopAt': ?stopAt,
      'systemData': ?systemData?.toMap(),
      'timeZoneId': ?timeZoneId,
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptional(map['notes'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      recurrencePattern: pulumi.decodeNullableObject(
        map['recurrencePattern'],
        RecurrencePatternResponse.fromMap,
      ),
      resourceOperationError: pulumi.decodeNullableObject(
        map['resourceOperationError'],
        ResourceOperationErrorResponse.fromMap,
      ),
      startAt: pulumi.decodeOptional(map['startAt'], pulumi.decodeString),
      stopAt: pulumi.decodeOptional(map['stopAt'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeZoneId: pulumi.decodeOptional(map['timeZoneId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
