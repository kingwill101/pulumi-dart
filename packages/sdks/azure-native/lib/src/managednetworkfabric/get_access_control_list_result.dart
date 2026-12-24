// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_control_list_match_configuration_response.dart';
import 'common_dynamic_match_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAccessControlList.
class GetAccessControlListResult {
  /// Access Control List file URL.
  final String? aclsUrl;

  /// Administrative state of the resource.
  final String? administrativeState;

  /// Switch configuration description.
  final String? annotation;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Configuration state of the resource.
  final String? configurationState;

  /// Input method to configure Access Control List.
  final String? configurationType;

  /// Default action that needs to be applied when no condition is matched. Example: Permit | Deny.
  final String? defaultAction;

  /// List of dynamic match configurations.
  final List<CommonDynamicMatchConfigurationResponse>?
  dynamicMatchConfigurations;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The last synced timestamp.
  final String? lastSyncedTime;

  /// The geo-location where the resource lives
  final String? location;

  /// List of match configurations.
  final List<AccessControlListMatchConfigurationResponse>? matchConfigurations;

  /// The name of the resource
  final String? name;

  /// Provisioning state of the resource.
  final String? provisioningState;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetAccessControlListResult].
  /// [aclsUrl] Access Control List file URL.
  /// [administrativeState] Administrative state of the resource.
  /// [annotation] Switch configuration description.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [configurationState] Configuration state of the resource.
  /// [configurationType] Input method to configure Access Control List.
  /// [defaultAction] Default action that needs to be applied when no condition is matched. Example: Permit | Deny.
  /// [dynamicMatchConfigurations] List of dynamic match configurations.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [lastSyncedTime] The last synced timestamp.
  /// [location] The geo-location where the resource lives
  /// [matchConfigurations] List of match configurations.
  /// [name] The name of the resource
  /// [provisioningState] Provisioning state of the resource.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.aclsUrl,
    this.administrativeState,
    this.annotation,
    this.azureApiVersion,
    this.configurationState,
    this.configurationType,
    String? defaultAction,
    this.dynamicMatchConfigurations,
    this.id,
    this.lastSyncedTime,
    this.location,
    this.matchConfigurations,
    this.name,
    this.provisioningState,
    this.systemData,
    this.tags,
    this.type,
  }) : defaultAction = defaultAction ?? 'Permit';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclsUrl': ?aclsUrl,
      'administrativeState': ?administrativeState,
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'configurationState': ?configurationState,
      'configurationType': ?configurationType,
      'defaultAction': ?defaultAction,
      'dynamicMatchConfigurations': ?switch (dynamicMatchConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CommonDynamicMatchConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lastSyncedTime': ?lastSyncedTime,
      'location': ?location,
      'matchConfigurations': ?switch (matchConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AccessControlListMatchConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclsUrl: pulumi.decodeOptional(map['aclsUrl'], pulumi.decodeString),
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      configurationState: pulumi.decodeOptional(
        map['configurationState'],
        pulumi.decodeString,
      ),
      configurationType: pulumi.decodeOptional(
        map['configurationType'],
        pulumi.decodeString,
      ),
      defaultAction: pulumi.decodeOptional(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      dynamicMatchConfigurations: pulumi.decodeOptional(
        map['dynamicMatchConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          CommonDynamicMatchConfigurationResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastSyncedTime: pulumi.decodeOptional(
        map['lastSyncedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      matchConfigurations: pulumi.decodeOptional(
        map['matchConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessControlListMatchConfigurationResponse.fromMap,
        ),
      ),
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
