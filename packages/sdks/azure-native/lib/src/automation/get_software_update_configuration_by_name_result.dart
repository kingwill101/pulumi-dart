// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_error_response_response.dart';
import 'software_update_configuration_tasks_response.dart';
import 'sucschedule_properties_response.dart';
import 'system_data_response.dart';
import 'update_configuration_response.dart';

/// Result data returned by getSoftwareUpdateConfigurationByName.
class const GetSoftwareUpdateConfigurationByNameResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// CreatedBy property, which only appears in the response.
  final String? createdBy,

  /// Creation time of the resource, which only appears in the response.
  final String? creationTime,

  /// Details of provisioning error
  final AutomationErrorResponseResponse? error,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// LastModifiedBy property, which only appears in the response.
  final String? lastModifiedBy,

  /// Last time resource was modified, which only appears in the response.
  final String? lastModifiedTime,

  /// The name of the resource
  final String? name,

  /// Provisioning state for the software update configuration, which only appears in the response.
  final String? provisioningState,

  /// Schedule information for the Software update configuration
  final SUCSchedulePropertiesResponse? scheduleInfo,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Tasks information for the Software update configuration.
  final SoftwareUpdateConfigurationTasksResponse? tasks,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// update specific properties for the Software update configuration
  final UpdateConfigurationResponse? updateConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdBy': ?createdBy,
      'creationTime': ?creationTime,
      'error': ?error?.toMap(),
      'id': ?id,
      'lastModifiedBy': ?lastModifiedBy,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'scheduleInfo': ?scheduleInfo?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tasks': ?tasks?.toMap(),
      'type': ?type,
      'updateConfiguration': ?updateConfiguration?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        AutomationErrorResponseResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedBy: pulumi.decodeOptional(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scheduleInfo: pulumi.decodeNullableObject(
        map['scheduleInfo'],
        SUCSchedulePropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tasks: pulumi.decodeNullableObject(
        map['tasks'],
        SoftwareUpdateConfigurationTasksResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateConfiguration: pulumi.decodeNullableObject(
        map['updateConfiguration'],
        UpdateConfigurationResponse.fromMap,
      ),
    );
  }
}
