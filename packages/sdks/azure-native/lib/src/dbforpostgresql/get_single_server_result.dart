// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_identity_response.dart';
import 'server_private_endpoint_connection_response.dart';
import 'single_server_sku_response.dart';
import 'storage_profile_response.dart';

/// Result data returned by getSingleServer.
class const GetSingleServerResult({
  /// The administrator's login name of a server. Can only be specified when the server is being created (and is required for creation).
  final String? administratorLogin,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Status showing whether the server data encryption is enabled with customer-managed keys.
  final String? byokEnforcement,

  /// Earliest restore point creation time (ISO8601 format)
  final String? earliestRestoreDate,

  /// The fully qualified domain name of a server.
  final String? fullyQualifiedDomainName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The Azure Active Directory identity of the server.
  final ResourceIdentityResponse? identity,

  /// Status showing whether the server enabled infrastructure encryption.
  final String? infrastructureEncryption,

  /// The geo-location where the resource lives
  final String? location,

  /// The master server id of a replica server.
  final String? masterServerId,

  /// Enforce a minimal Tls version for the server.
  final String? minimalTlsVersion,

  /// The name of the resource
  final String? name,

  /// List of private endpoint connections on a server
  final List<ServerPrivateEndpointConnectionResponse>?
  privateEndpointConnections,

  /// Whether or not public network access is allowed for this server. Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final String? publicNetworkAccess,

  /// The maximum number of replicas that a master server can have.
  final int? replicaCapacity,

  /// The replication role of the server.
  final String? replicationRole,

  /// The SKU (pricing tier) of the server.
  final SingleServerSkuResponse? sku,

  /// Enable ssl enforcement or not when connect to server.
  final String? sslEnforcement,

  /// Storage profile of a server.
  final StorageProfileResponse? storageProfile,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// A state of a server that is visible to user.
  final String? userVisibleState,

  /// Server version.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'azureApiVersion': ?azureApiVersion,
      'byokEnforcement': ?byokEnforcement,
      'earliestRestoreDate': ?earliestRestoreDate,
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'infrastructureEncryption': ?infrastructureEncryption,
      'location': ?location,
      'masterServerId': ?masterServerId,
      'minimalTlsVersion': ?minimalTlsVersion,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ServerPrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'publicNetworkAccess': ?publicNetworkAccess,
      'replicaCapacity': ?replicaCapacity,
      'replicationRole': ?replicationRole,
      'sku': ?sku?.toMap(),
      'sslEnforcement': ?sslEnforcement,
      'storageProfile': ?storageProfile?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'userVisibleState': ?userVisibleState,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      byokEnforcement: pulumi.decodeOptional(
        map['byokEnforcement'],
        pulumi.decodeString,
      ),
      earliestRestoreDate: pulumi.decodeOptional(
        map['earliestRestoreDate'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptional(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ResourceIdentityResponse.fromMap,
      ),
      infrastructureEncryption: pulumi.decodeOptional(
        map['infrastructureEncryption'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      masterServerId: pulumi.decodeOptional(
        map['masterServerId'],
        pulumi.decodeString,
      ),
      minimalTlsVersion: pulumi.decodeOptional(
        map['minimalTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerPrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      replicaCapacity: pulumi.decodeOptional(
        map['replicaCapacity'],
        pulumi.decodeInt,
      ),
      replicationRole: pulumi.decodeOptional(
        map['replicationRole'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        SingleServerSkuResponse.fromMap,
      ),
      sslEnforcement: pulumi.decodeOptional(
        map['sslEnforcement'],
        pulumi.decodeString,
      ),
      storageProfile: pulumi.decodeNullableObject(
        map['storageProfile'],
        StorageProfileResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userVisibleState: pulumi.decodeOptional(
        map['userVisibleState'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
