// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_store_properties_format_response_managed_resource_group_configuration.dart';

/// Artifact store properties.
class const ArtifactStorePropertiesFormatResponse({
  /// The artifact store backing resource network access type
  final pulumi.Input<String?>? backingResourcePublicNetworkAccess,
  final pulumi.Input<
    ArtifactStorePropertiesFormatResponseManagedResourceGroupConfiguration?
  >?
  managedResourceGroupConfiguration,

  /// The provisioning state of the application groups resource.
  required final pulumi.Input<String> provisioningState,

  /// The replication strategy.
  final pulumi.Input<String?>? replicationStrategy,

  /// The created storage resource id
  required final pulumi.Input<String> storageResourceId,

  /// The artifact store type.
  final pulumi.Input<String?>? storeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backingResourcePublicNetworkAccess': ?backingResourcePublicNetworkAccess,
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ArtifactStorePropertiesFormatResponseManagedResourceGroupConfiguration,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'replicationStrategy': ?replicationStrategy,
      'storageResourceId': storageResourceId,
      'storeType': ?storeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backingResourcePublicNetworkAccess: pulumi.decodeOptionalInput(
        map['backingResourcePublicNetworkAccess'],
        pulumi.decodeString,
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ArtifactStorePropertiesFormatResponseManagedResourceGroupConfiguration
            .fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      replicationStrategy: pulumi.decodeOptionalInput(
        map['replicationStrategy'],
        pulumi.decodeString,
      ),
      storageResourceId: pulumi.decodeInput(
        map['storageResourceId'],
        pulumi.decodeString,
      ),
      storeType: pulumi.decodeOptionalInput(
        map['storeType'],
        pulumi.decodeString,
      ),
    );
  }
}
