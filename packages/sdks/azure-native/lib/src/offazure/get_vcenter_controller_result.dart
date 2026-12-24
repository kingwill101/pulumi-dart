// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_error_details_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVcenterController.
class const GetVcenterControllerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the timestamp marking vCenter creation.
  final String? createdTimestamp,

  /// Gets the errors.
  final List<HealthErrorDetailsResponse>? errors,

  /// Gets or sets the FQDN/IPAddress of the vCenter.
  final String? fqdn,

  /// Gets or sets the friendly name of the vCenter.
  final String? friendlyName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Gets the instance UUID of the vCenter.
  final String? instanceUuid,

  /// The name of the resource
  final String? name,

  /// Gets the performance statistics enabled on the vCenter.
  final String? perfStatisticsLevel,

  /// Gets or sets the port of the vCenter.
  final String? port,

  /// The status of the last operation.
  final String? provisioningState,

  /// Gets or sets the run as account ID of the vCenter.
  final String? runAsAccountId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Gets the timestamp marking last updated on the vCenter.
  final String? updatedTimestamp,

  /// Gets the version of the vCenter.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createdTimestamp': ?createdTimestamp,
      'errors': ?switch (errors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            HealthErrorDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'fqdn': ?fqdn,
      'friendlyName': ?friendlyName,
      'id': ?id,
      'instanceUuid': ?instanceUuid,
      'name': ?name,
      'perfStatisticsLevel': ?perfStatisticsLevel,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'runAsAccountId': ?runAsAccountId,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'updatedTimestamp': ?updatedTimestamp,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTimestamp: pulumi.decodeOptional(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeOptional(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, HealthErrorDetailsResponse.fromMap),
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceUuid: pulumi.decodeOptional(
        map['instanceUuid'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      perfStatisticsLevel: pulumi.decodeOptional(
        map['perfStatisticsLevel'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptional(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeOptional(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
