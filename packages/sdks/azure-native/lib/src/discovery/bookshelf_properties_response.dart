// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bookshelf_key_vault_properties_response.dart';
import 'private_endpoint_connection_response.dart';
import 'user_assigned_identity_response.dart';
import 'with_mobo_broker_resources_response.dart';

/// Bookshelf properties
class const BookshelfPropertiesResponse({
  /// The bookshelf data plane API URI
  required final pulumi.Input<String> bookshelfUri,

  /// Whether or not to use a customer managed key when encrypting data at rest
  final pulumi.Input<String?>? customerManagedKeys,

  /// The key to use for encrypting data at rest when customer managed keys are enabled. Required if Customer Managed Keys is enabled.
  final pulumi.Input<BookshelfKeyVaultPropertiesResponse?>? keyVaultProperties,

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

  /// Search Subnet ID for search resources.
  final pulumi.Input<String?>? searchSubnetId,

  /// User assigned identity IDs to be used by knowledgebase workloads. The key value must be the resource ID of the identity resource.
  final pulumi.Input<Map<String, UserAssignedIdentityResponse>?>?
  workloadIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bookshelfUri': bookshelfUri,
      'customerManagedKeys': ?customerManagedKeys,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            BookshelfKeyVaultPropertiesResponse,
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
      'searchSubnetId': ?searchSubnetId,
      'workloadIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserAssignedIdentityResponse>,
            Map<String, Map<String, dynamic>>
          >(
            workloadIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserAssignedIdentityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bookshelfUri: pulumi.decodeInput(
        map['bookshelfUri'],
        pulumi.decodeString,
      ),
      customerManagedKeys: pulumi.decodeOptionalInput(
        map['customerManagedKeys'],
        pulumi.decodeString,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        BookshelfKeyVaultPropertiesResponse.fromMap,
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
      searchSubnetId: pulumi.decodeOptionalInput(
        map['searchSubnetId'],
        pulumi.decodeString,
      ),
      workloadIdentities: pulumi.decodeOptionalInput(
        map['workloadIdentities'],
        (value) =>
            pulumi.decodeObjectMap(value, UserAssignedIdentityResponse.fromMap),
      ),
    );
  }
}
