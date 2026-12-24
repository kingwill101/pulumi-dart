// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'private_link_service_connection_state_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';
import 'workspace_private_endpoint_resource_response.dart';

/// The Private Endpoint Connection resource.
class const PrivateEndpointConnectionResponse({
  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,

  /// *Same as workspace location.
  final pulumi.Input<String?>? location,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The Private Endpoint resource.
  final pulumi.Input<WorkspacePrivateEndpointResourceResponse?>?
  privateEndpoint,

  /// The connection state.
  final pulumi.Input<PrivateLinkServiceConnectionStateResponse?>?
  privateLinkServiceConnectionState,

  /// The current provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// Optional. This field is required to be implemented by the RP because AML is supporting more than one tier
  final pulumi.Input<SkuResponse?>? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': name,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspacePrivateEndpointResourceResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            SkuResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        WorkspacePrivateEndpointResourceResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
