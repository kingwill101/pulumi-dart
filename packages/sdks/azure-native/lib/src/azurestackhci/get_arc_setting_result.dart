// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arc_connectivity_properties_response.dart';
import 'default_extension_details_response.dart';
import 'per_node_state_response.dart';
import 'system_data_response.dart';

/// Result data returned by getArcSetting.
class const GetArcSettingResult({
  /// Aggregate state of Arc agent across the nodes in this HCI cluster.
  final String? aggregateState,

  /// App id of arc AAD identity.
  final String? arcApplicationClientId,

  /// Object id of arc AAD identity.
  final String? arcApplicationObjectId,

  /// Tenant id of arc AAD identity.
  final String? arcApplicationTenantId,

  /// The resource group that hosts the Arc agents, ie. Hybrid Compute Machine resources.
  final String? arcInstanceResourceGroup,

  /// Object id of arc AAD service principal.
  final String? arcServicePrincipalObjectId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// contains connectivity related configuration for ARC resources
  final List<ArcConnectivityPropertiesResponse>? connectivityProperties,

  /// Properties for each of the default extensions category
  final List<DefaultExtensionDetailsResponse>? defaultExtensions,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// State of Arc agent in each of the nodes.
  final List<PerNodeStateResponse>? perNodeDetails,

  /// Provisioning state of the ArcSetting proxy resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregateState': ?aggregateState,
      'arcApplicationClientId': ?arcApplicationClientId,
      'arcApplicationObjectId': ?arcApplicationObjectId,
      'arcApplicationTenantId': ?arcApplicationTenantId,
      'arcInstanceResourceGroup': ?arcInstanceResourceGroup,
      'arcServicePrincipalObjectId': ?arcServicePrincipalObjectId,
      'azureApiVersion': ?azureApiVersion,
      'connectivityProperties': ?switch (connectivityProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ArcConnectivityPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultExtensions': ?switch (defaultExtensions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DefaultExtensionDetailsResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'perNodeDetails': ?switch (perNodeDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PerNodeStateResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregateState: pulumi.decodeOptional(
        map['aggregateState'],
        pulumi.decodeString,
      ),
      arcApplicationClientId: pulumi.decodeOptional(
        map['arcApplicationClientId'],
        pulumi.decodeString,
      ),
      arcApplicationObjectId: pulumi.decodeOptional(
        map['arcApplicationObjectId'],
        pulumi.decodeString,
      ),
      arcApplicationTenantId: pulumi.decodeOptional(
        map['arcApplicationTenantId'],
        pulumi.decodeString,
      ),
      arcInstanceResourceGroup: pulumi.decodeOptional(
        map['arcInstanceResourceGroup'],
        pulumi.decodeString,
      ),
      arcServicePrincipalObjectId: pulumi.decodeOptional(
        map['arcServicePrincipalObjectId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectivityProperties: pulumi.decodeOptional(
        map['connectivityProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          ArcConnectivityPropertiesResponse.fromMap,
        ),
      ),
      defaultExtensions: pulumi.decodeOptional(
        map['defaultExtensions'],
        (value) => pulumi.decodeObjectList(
          value,
          DefaultExtensionDetailsResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      perNodeDetails: pulumi.decodeOptional(
        map['perNodeDetails'],
        (value) => pulumi.decodeObjectList(value, PerNodeStateResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
