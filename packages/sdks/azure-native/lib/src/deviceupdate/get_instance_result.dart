// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'diagnostic_storage_properties_response.dart';
import 'iot_hub_settings_response.dart';
import 'system_data_response.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// Parent Device Update Account name which Instance belongs to.
  final String? accountName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Customer-initiated diagnostic log collection storage properties
  final DiagnosticStoragePropertiesResponse? diagnosticStorageProperties,

  /// Enables or Disables the diagnostic logs collection
  final bool? enableDiagnostics,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// List of IoT Hubs associated with the account.
  final List<IotHubSettingsResponse>? iotHubs,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning state.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'azureApiVersion': ?azureApiVersion,
      'diagnosticStorageProperties': ?diagnosticStorageProperties?.toMap(),
      'enableDiagnostics': ?enableDiagnostics,
      'id': ?id,
      'iotHubs': ?switch (iotHubs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<IotHubSettingsResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptional(
        map['accountName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      diagnosticStorageProperties: pulumi.decodeNullableObject(
        map['diagnosticStorageProperties'],
        DiagnosticStoragePropertiesResponse.fromMap,
      ),
      enableDiagnostics: pulumi.decodeOptional(
        map['enableDiagnostics'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      iotHubs: pulumi.decodeOptional(
        map['iotHubs'],
        (value) =>
            pulumi.decodeObjectList(value, IotHubSettingsResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
