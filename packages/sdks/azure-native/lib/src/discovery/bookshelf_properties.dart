// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bookshelf_key_vault_properties.dart';

/// Bookshelf properties
class const BookshelfProperties({
  /// Whether or not to use a customer managed key when encrypting data at rest
  final pulumi.Input<dynamic>? customerManagedKeys,

  /// The key to use for encrypting data at rest when customer managed keys are enabled. Required if Customer Managed Keys is enabled.
  final pulumi.Input<BookshelfKeyVaultProperties?>? keyVaultProperties,

  /// The Log Analytics Cluster to use for debug logs. This is required when Customer Managed Keys are enabled.
  final pulumi.Input<String?>? logAnalyticsClusterId,

  /// Private Endpoint Subnet ID for private endpoint connections.
  final pulumi.Input<String?>? privateEndpointSubnetId,

  /// Whether or not public network access is allowed for this resource. For security reasons, it is recommended to disable it whenever possible.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// Search Subnet ID for search resources.
  final pulumi.Input<String?>? searchSubnetId,

  /// User assigned identity IDs to be used by knowledgebase workloads. The key value must be the resource ID of the identity resource.
  final pulumi.Input<List<String>?>? workloadIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeys': ?customerManagedKeys,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            BookshelfKeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'logAnalyticsClusterId': ?logAnalyticsClusterId,
      'privateEndpointSubnetId': ?privateEndpointSubnetId,
      'publicNetworkAccess': ?publicNetworkAccess,
      'searchSubnetId': ?searchSubnetId,
      'workloadIdentities': ?workloadIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeys: pulumi.decodeOptionalInput(
        map['customerManagedKeys'],
        (value) => value,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        BookshelfKeyVaultProperties.fromMap,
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
      searchSubnetId: pulumi.decodeOptionalInput(
        map['searchSubnetId'],
        pulumi.decodeString,
      ),
      workloadIdentities: pulumi.decodeOptionalInput(
        map['workloadIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
