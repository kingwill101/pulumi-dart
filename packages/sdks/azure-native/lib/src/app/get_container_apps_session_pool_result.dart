// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_container_template_response.dart';
import 'dynamic_pool_configuration_response.dart';
import 'managed_identity_setting_response.dart';
import 'managed_service_identity_response.dart';
import 'scale_configuration_response.dart';
import 'session_network_configuration_response.dart';
import 'session_pool_secret_response.dart';
import 'system_data_response.dart';

/// Result data returned by getContainerAppsSessionPool.
class const GetContainerAppsSessionPoolResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The container type of the sessions.
  final String? containerType,

  /// The custom container configuration if the containerType is CustomContainer.
  final CustomContainerTemplateResponse? customContainerTemplate,

  /// The pool configuration if the poolManagementType is dynamic.
  final DynamicPoolConfigurationResponse? dynamicPoolConfiguration,

  /// Resource ID of the session pool's environment.
  final String? environmentId,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Managed identities needed by a session pool to interact with other Azure services to not maintain any secrets or credentials in code.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// Optional settings for a Managed Identity that is assigned to the Session pool.
  final List<ManagedIdentitySettingResponse>? managedIdentitySettings,

  /// The name of the resource
  final String? name,

  /// The number of nodes the session pool is using.
  final int? nodeCount,

  /// The endpoint to manage the pool.
  final String? poolManagementEndpoint,

  /// The pool management type of the session pool.
  final String? poolManagementType,

  /// Provisioning state of the session pool.
  final String? provisioningState,

  /// The scale configuration of the session pool.
  final ScaleConfigurationResponse? scaleConfiguration,

  /// The secrets of the session pool.
  final List<SessionPoolSecretResponse>? secrets,

  /// The network configuration of the sessions in the session pool.
  final SessionNetworkConfigurationResponse? sessionNetworkConfiguration,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'containerType': ?containerType,
      'customContainerTemplate': ?customContainerTemplate?.toMap(),
      'dynamicPoolConfiguration': ?dynamicPoolConfiguration?.toMap(),
      'environmentId': ?environmentId,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'managedIdentitySettings': ?switch (managedIdentitySettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagedIdentitySettingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'nodeCount': ?nodeCount,
      'poolManagementEndpoint': ?poolManagementEndpoint,
      'poolManagementType': ?poolManagementType,
      'provisioningState': ?provisioningState,
      'scaleConfiguration': ?scaleConfiguration?.toMap(),
      'secrets': ?switch (secrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SessionPoolSecretResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sessionNetworkConfiguration': ?sessionNetworkConfiguration?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerType: pulumi.decodeOptional(
        map['containerType'],
        pulumi.decodeString,
      ),
      customContainerTemplate: pulumi.decodeNullableObject(
        map['customContainerTemplate'],
        CustomContainerTemplateResponse.fromMap,
      ),
      dynamicPoolConfiguration: pulumi.decodeNullableObject(
        map['dynamicPoolConfiguration'],
        DynamicPoolConfigurationResponse.fromMap,
      ),
      environmentId: pulumi.decodeOptional(
        map['environmentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedIdentitySettings: pulumi.decodeOptional(
        map['managedIdentitySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedIdentitySettingResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeCount: pulumi.decodeOptional(map['nodeCount'], pulumi.decodeInt),
      poolManagementEndpoint: pulumi.decodeOptional(
        map['poolManagementEndpoint'],
        pulumi.decodeString,
      ),
      poolManagementType: pulumi.decodeOptional(
        map['poolManagementType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scaleConfiguration: pulumi.decodeNullableObject(
        map['scaleConfiguration'],
        ScaleConfigurationResponse.fromMap,
      ),
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) =>
            pulumi.decodeObjectList(value, SessionPoolSecretResponse.fromMap),
      ),
      sessionNetworkConfiguration: pulumi.decodeNullableObject(
        map['sessionNetworkConfiguration'],
        SessionNetworkConfigurationResponse.fromMap,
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
