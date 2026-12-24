// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_hsm_sku.dart';
import 'managed_service_identity.dart';
import 'mhsmprivate_link_service_connection_state.dart';

/// {@template pulumi_keyvault_mhsmprivate_endpoint_connection_args_doc}
/// The set of arguments for MHSMPrivateEndpointConnection.
/// {@endtemplate}
/// {@macro pulumi_keyvault_mhsmprivate_endpoint_connection_args_doc}
class const MHSMPrivateEndpointConnectionArgs({
  /// Managed service identity
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the managed HSM Pool.
  required final pulumi.Input<String> name,

  /// Name of the private endpoint connection associated with the managed hsm pool.
  final pulumi.Input<String?>? privateEndpointConnectionName,

  /// Approval state of the private link connection.
  final pulumi.Input<MHSMPrivateLinkServiceConnectionState?>?
  privateLinkServiceConnectionState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SKU details
  final pulumi.Input<ManagedHsmSku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': name,
      'privateEndpointConnectionName': ?privateEndpointConnectionName,
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            MHSMPrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedHsmSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateEndpointConnectionName: pulumi.decodeOptionalInput(
        map['privateEndpointConnectionName'],
        pulumi.decodeString,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        MHSMPrivateLinkServiceConnectionState.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ManagedHsmSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
