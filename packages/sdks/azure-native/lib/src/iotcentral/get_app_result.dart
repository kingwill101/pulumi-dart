// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_sku_info_response.dart';
import 'network_rule_sets_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_assigned_service_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getApp.
class const GetAppResult({
  /// The ID of the application.
  final String? applicationId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The display name of the application.
  final String? displayName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The managed identities for the IoT Central application.
  final SystemAssignedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Network Rule Set Properties of this IoT Central application.
  final NetworkRuleSetsResponse? networkRuleSets,

  /// Private endpoint connections created on this IoT Central application.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// The provisioning state of the application.
  final String? provisioningState,

  /// Whether requests from the public network are allowed.
  final String? publicNetworkAccess,

  /// A valid instance SKU.
  final AppSkuInfoResponse? sku,

  /// The current state of the application.
  final String? state,

  /// The subdomain of the application.
  final String? subdomain,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The ID of the application template, which is a blueprint that defines the characteristics and behaviors of an application. Optional; if not specified, defaults to a blank blueprint and allows the application to be defined from scratch.
  final String? template,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'networkRuleSets': ?networkRuleSets?.toMap(),
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'sku': ?sku?.toMap(),
      'state': ?state,
      'subdomain': ?subdomain,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'template': ?template,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptional(
        map['applicationId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        SystemAssignedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkRuleSets: pulumi.decodeNullableObject(
        map['networkRuleSets'],
        NetworkRuleSetsResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], AppSkuInfoResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subdomain: pulumi.decodeOptional(map['subdomain'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeOptional(map['template'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
