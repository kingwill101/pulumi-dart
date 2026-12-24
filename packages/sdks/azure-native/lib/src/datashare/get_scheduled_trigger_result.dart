// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getScheduledTrigger.
class const GetScheduledTriggerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time at which the trigger was created.
  final String? createdAt,

  /// The resource id of the azure resource
  final String? id,

  /// Kind of synchronization on trigger.
  /// Expected value is 'ScheduleBased'.
  final String? kind,

  /// Name of the azure resource
  final String? name,

  /// Gets the provisioning state
  final String? provisioningState,

  /// Recurrence Interval
  final String? recurrenceInterval,

  /// Synchronization mode
  final String? synchronizationMode,

  /// Synchronization time
  final String? synchronizationTime,

  /// System Data of the Azure resource.
  final SystemDataResponse? systemData,

  /// Gets the trigger state
  final String? triggerStatus,

  /// Type of the azure resource
  final String? type,

  /// Name of the user who created the trigger.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdAt': ?createdAt,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'recurrenceInterval': ?recurrenceInterval,
      'synchronizationMode': ?synchronizationMode,
      'synchronizationTime': ?synchronizationTime,
      'systemData': ?systemData?.toMap(),
      'triggerStatus': ?triggerStatus,
      'type': ?type,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      recurrenceInterval: pulumi.decodeOptional(
        map['recurrenceInterval'],
        pulumi.decodeString,
      ),
      synchronizationMode: pulumi.decodeOptional(
        map['synchronizationMode'],
        pulumi.decodeString,
      ),
      synchronizationTime: pulumi.decodeOptional(
        map['synchronizationTime'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      triggerStatus: pulumi.decodeOptional(
        map['triggerStatus'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
