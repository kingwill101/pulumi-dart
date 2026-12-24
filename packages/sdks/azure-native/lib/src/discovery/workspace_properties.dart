// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity.dart';
import 'key_vault_properties.dart';

/// Workspace properties
class const WorkspaceProperties({
  /// Agent Subnet ID for agent resources.
  final pulumi.Input<String?>? agentSubnetId,

  /// Whether or not to use a customer managed key when encrypting data at rest
  final pulumi.Input<dynamic>? customerManagedKeys,

  /// The key to use for encrypting data at rest when customer managed keys are enabled.
  final pulumi.Input<KeyVaultProperties?>? keyVaultProperties,

  /// The Log Analytics Cluster to use for debug logs. This is required when Customer Managed Keys are enabled.
  final pulumi.Input<String?>? logAnalyticsClusterId,

  /// Private Endpoint Subnet ID for private endpoint connections.
  final pulumi.Input<String?>? privateEndpointSubnetId,

  /// Whether or not public network access is allowed for this resource. For security reasons, it is recommended to disable it whenever possible.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// List of linked SuperComputers.
  final pulumi.Input<List<String>?>? supercomputerIds,

  /// Identity IDs used for leveraging Workspace resources.
  required final pulumi.Input<Identity> workspaceIdentity,

  /// Function Subnet ID for workspace resources.
  final pulumi.Input<String?>? workspaceSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSubnetId': ?agentSubnetId,
      'customerManagedKeys': ?customerManagedKeys,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'logAnalyticsClusterId': ?logAnalyticsClusterId,
      'privateEndpointSubnetId': ?privateEndpointSubnetId,
      'publicNetworkAccess': ?publicNetworkAccess,
      'supercomputerIds': ?supercomputerIds,
      'workspaceIdentity':
          pulumi.Input.mapInputValue<Identity, Map<String, dynamic>>(
            workspaceIdentity,
            (value) => value.toMap(),
          ),
      'workspaceSubnetId': ?workspaceSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentSubnetId: pulumi.decodeOptionalInput(
        map['agentSubnetId'],
        pulumi.decodeString,
      ),
      customerManagedKeys: pulumi.decodeOptionalInput(
        map['customerManagedKeys'],
        (value) => value,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultProperties.fromMap,
      ),
      logAnalyticsClusterId: pulumi.decodeOptionalInput(
        map['logAnalyticsClusterId'],
        pulumi.decodeString,
      ),
      privateEndpointSubnetId: pulumi.decodeOptionalInput(
        map['privateEndpointSubnetId'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      supercomputerIds: pulumi.decodeOptionalInput(
        map['supercomputerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceIdentity: pulumi.decodeObjectInput(
        map['workspaceIdentity'],
        Identity.fromMap,
      ),
      workspaceSubnetId: pulumi.decodeOptionalInput(
        map['workspaceSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
