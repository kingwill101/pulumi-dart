// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_response.dart';
import 'key_vault_properties_response.dart';
import 'private_endpoint_connection_response.dart';
import 'with_mobo_broker_resources_response.dart';

/// Workspace properties
class const WorkspacePropertiesResponse({
  /// Agent Subnet ID for agent resources.
  final pulumi.Input<String?>? agentSubnetId,

  /// Whether or not to use a customer managed key when encrypting data at rest
  final pulumi.Input<String?>? customerManagedKeys,

  /// The key to use for encrypting data at rest when customer managed keys are enabled.
  final pulumi.Input<KeyVaultPropertiesResponse?>? keyVaultProperties,

  /// The Log Analytics Cluster to use for debug logs. This is required when Customer Managed Keys are enabled.
  final pulumi.Input<String?>? logAnalyticsClusterId,

  /// Managed-On-Behalf-Of configuration properties. This configuration exists for the resources where a resource provider manages those resources on behalf of the resource owner.
  required final pulumi.Input<WithMoboBrokerResourcesResponse>
  managedOnBehalfOfConfiguration,

  /// The resource group for resources managed on behalf of customer.
  required final pulumi.Input<String> managedResourceGroup,

  /// List of private endpoint connections.
  required final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections,

  /// Private Endpoint Subnet ID for private endpoint connections.
  final pulumi.Input<String?>? privateEndpointSubnetId,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Whether or not public network access is allowed for this resource. For security reasons, it is recommended to disable it whenever possible.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// List of linked SuperComputers.
  final pulumi.Input<List<String>?>? supercomputerIds,

  /// workspace API endpoint Uri.
  required final pulumi.Input<String> workspaceApiUri,

  /// Identity IDs used for leveraging Workspace resources.
  required final pulumi.Input<IdentityResponse> workspaceIdentity,

  /// Function Subnet ID for workspace resources.
  final pulumi.Input<String?>? workspaceSubnetId,

  /// workspace User Interface Uri.
  required final pulumi.Input<String> workspaceUiUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentSubnetId': ?agentSubnetId,
      'customerManagedKeys': ?customerManagedKeys,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'logAnalyticsClusterId': ?logAnalyticsClusterId,
      'managedOnBehalfOfConfiguration':
          pulumi.Input.mapInputValue<
            WithMoboBrokerResourcesResponse,
            Map<String, dynamic>
          >(managedOnBehalfOfConfiguration, (value) => value.toMap()),
      'managedResourceGroup': managedResourceGroup,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateEndpointSubnetId': ?privateEndpointSubnetId,
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'supercomputerIds': ?supercomputerIds,
      'workspaceApiUri': workspaceApiUri,
      'workspaceIdentity':
          pulumi.Input.mapInputValue<IdentityResponse, Map<String, dynamic>>(
            workspaceIdentity,
            (value) => value.toMap(),
          ),
      'workspaceSubnetId': ?workspaceSubnetId,
      'workspaceUiUri': workspaceUiUri,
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
        pulumi.decodeString,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultPropertiesResponse.fromMap,
      ),
      logAnalyticsClusterId: pulumi.decodeOptionalInput(
        map['logAnalyticsClusterId'],
        pulumi.decodeString,
      ),
      managedOnBehalfOfConfiguration: pulumi.decodeObjectInput(
        map['managedOnBehalfOfConfiguration'],
        WithMoboBrokerResourcesResponse.fromMap,
      ),
      managedResourceGroup: pulumi.decodeInput(
        map['managedResourceGroup'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      privateEndpointSubnetId: pulumi.decodeOptionalInput(
        map['privateEndpointSubnetId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      supercomputerIds: pulumi.decodeOptionalInput(
        map['supercomputerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      workspaceApiUri: pulumi.decodeInput(
        map['workspaceApiUri'],
        pulumi.decodeString,
      ),
      workspaceIdentity: pulumi.decodeObjectInput(
        map['workspaceIdentity'],
        IdentityResponse.fromMap,
      ),
      workspaceSubnetId: pulumi.decodeOptionalInput(
        map['workspaceSubnetId'],
        pulumi.decodeString,
      ),
      workspaceUiUri: pulumi.decodeInput(
        map['workspaceUiUri'],
        pulumi.decodeString,
      ),
    );
  }
}
