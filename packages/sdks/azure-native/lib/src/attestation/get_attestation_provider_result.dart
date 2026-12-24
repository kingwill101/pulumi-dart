// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAttestationProvider.
class GetAttestationProviderResult {
  /// Gets the uri of attestation service
  final String? attestUri;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// List of private endpoint connections associated with the attestation provider.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// Controls whether traffic from the public network is allowed to access the Attestation Provider APIs.
  final String? publicNetworkAccess;

  /// Status of attestation service.
  final String? status;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The setting that controls whether authentication is enabled or disabled for TPM Attestation REST APIs.
  final String? tpmAttestationAuthentication;

  /// Trust model for the attestation provider.
  final String? trustModel;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetAttestationProviderResult].
  /// [attestUri] Gets the uri of attestation service
  /// [azureApiVersion] The Azure API version of the resource.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [privateEndpointConnections] List of private endpoint connections associated with the attestation provider.
  /// [publicNetworkAccess] Controls whether traffic from the public network is allowed to access the Attestation Provider APIs.
  /// [status] Status of attestation service.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [tpmAttestationAuthentication] The setting that controls whether authentication is enabled or disabled for TPM Attestation REST APIs.
  /// [trustModel] Trust model for the attestation provider.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.attestUri,
    this.azureApiVersion,
    this.id,
    this.location,
    this.name,
    this.privateEndpointConnections,
    String? publicNetworkAccess,
    this.status,
    this.systemData,
    this.tags,
    String? tpmAttestationAuthentication,
    this.trustModel,
    this.type,
  }) : publicNetworkAccess = publicNetworkAccess ?? 'Enabled',
       tpmAttestationAuthentication = tpmAttestationAuthentication ?? 'Enabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attestUri': ?attestUri,
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'publicNetworkAccess': ?publicNetworkAccess,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'tpmAttestationAuthentication': ?tpmAttestationAuthentication,
      'trustModel': ?trustModel,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attestUri: pulumi.decodeOptional(map['attestUri'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tpmAttestationAuthentication: pulumi.decodeOptional(
        map['tpmAttestationAuthentication'],
        pulumi.decodeString,
      ),
      trustModel: pulumi.decodeOptional(map['trustModel'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
