// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_properties_response.dart';
import 'identity_response.dart';
import 'network_rule_set_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getVolumeGroup.
class const GetVolumeGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Type of encryption
  final String? encryption,

  /// Encryption Properties describing Key Vault and Identity information
  final EncryptionPropertiesResponse? encryptionProperties,

  /// A boolean indicating whether or not Data Integrity Check is enabled
  final bool? enforceDataIntegrityCheckForIscsi,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the resource.
  final IdentityResponse? identity,

  /// The name of the resource
  final String? name,

  /// A collection of rules governing the accessibility from specific network locations.
  final NetworkRuleSetResponse? networkAcls,

  /// The list of Private Endpoint Connections.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// Type of storage target
  final String? protocolType,

  /// State of the operation on the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'encryption': ?encryption,
      'encryptionProperties': ?encryptionProperties?.toMap(),
      'enforceDataIntegrityCheckForIscsi': ?enforceDataIntegrityCheckForIscsi,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'name': ?name,
      'networkAcls': ?networkAcls?.toMap(),
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'protocolType': ?protocolType,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptional(map['encryption'], pulumi.decodeString),
      encryptionProperties: pulumi.decodeNullableObject(
        map['encryptionProperties'],
        EncryptionPropertiesResponse.fromMap,
      ),
      enforceDataIntegrityCheckForIscsi: pulumi.decodeOptional(
        map['enforceDataIntegrityCheckForIscsi'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAcls: pulumi.decodeNullableObject(
        map['networkAcls'],
        NetworkRuleSetResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      protocolType: pulumi.decodeOptional(
        map['protocolType'],
        pulumi.decodeString,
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
