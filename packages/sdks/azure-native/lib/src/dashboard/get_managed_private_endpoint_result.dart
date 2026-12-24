// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_private_endpoint_connection_state_response.dart';
import 'system_data_response.dart';

/// Result data returned by getManagedPrivateEndpoint.
class const GetManagedPrivateEndpointResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The state of managed private endpoint connection.
  final ManagedPrivateEndpointConnectionStateResponse? connectionState,

  /// The group Ids of the managed private endpoint.
  final List<String>? groupIds,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The ARM resource ID of the resource for which the managed private endpoint is pointing to.
  final String? privateLinkResourceId,

  /// The region of the resource to which the managed private endpoint is pointing to.
  final String? privateLinkResourceRegion,

  /// The private IP of private endpoint after approval. This property is empty before connection is approved.
  final String? privateLinkServicePrivateIP,

  /// The URL of the data store behind the private link service. It would be the URL in the Grafana data source configuration page without the protocol and port.
  final String? privateLinkServiceUrl,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// User input request message of the managed private endpoint.
  final String? requestMessage,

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
      'connectionState': ?connectionState?.toMap(),
      'groupIds': ?groupIds,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privateLinkResourceId': ?privateLinkResourceId,
      'privateLinkResourceRegion': ?privateLinkResourceRegion,
      'privateLinkServicePrivateIP': ?privateLinkServicePrivateIP,
      'privateLinkServiceUrl': ?privateLinkServiceUrl,
      'provisioningState': ?provisioningState,
      'requestMessage': ?requestMessage,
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
      connectionState: pulumi.decodeNullableObject(
        map['connectionState'],
        ManagedPrivateEndpointConnectionStateResponse.fromMap,
      ),
      groupIds: pulumi.decodeOptional(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateLinkResourceId: pulumi.decodeOptional(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      privateLinkResourceRegion: pulumi.decodeOptional(
        map['privateLinkResourceRegion'],
        pulumi.decodeString,
      ),
      privateLinkServicePrivateIP: pulumi.decodeOptional(
        map['privateLinkServicePrivateIP'],
        pulumi.decodeString,
      ),
      privateLinkServiceUrl: pulumi.decodeOptional(
        map['privateLinkServiceUrl'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeOptional(
        map['requestMessage'],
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
