// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'artifact_store_properties_format_managed_resource_group_configuration.dart';

/// Artifact store properties.
class const ArtifactStorePropertiesFormat({
  /// The artifact store backing resource network access type
  final pulumi.Input<dynamic>? backingResourcePublicNetworkAccess,
  final pulumi.Input<
    ArtifactStorePropertiesFormatManagedResourceGroupConfiguration?
  >?
  managedResourceGroupConfiguration,

  /// The replication strategy.
  final pulumi.Input<dynamic>? replicationStrategy,

  /// The artifact store type.
  final pulumi.Input<dynamic>? storeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backingResourcePublicNetworkAccess': ?backingResourcePublicNetworkAccess,
      'managedResourceGroupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ArtifactStorePropertiesFormatManagedResourceGroupConfiguration,
            Map<String, dynamic>
          >(managedResourceGroupConfiguration, (value) => value.toMap()),
      'replicationStrategy': ?replicationStrategy,
      'storeType': ?storeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backingResourcePublicNetworkAccess: pulumi.decodeOptionalInput(
        map['backingResourcePublicNetworkAccess'],
        (value) => value,
      ),
      managedResourceGroupConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedResourceGroupConfiguration'],
        ArtifactStorePropertiesFormatManagedResourceGroupConfiguration.fromMap,
      ),
      replicationStrategy: pulumi.decodeOptionalInput(
        map['replicationStrategy'],
        (value) => value,
      ),
      storeType: pulumi.decodeOptionalInput(map['storeType'], (value) => value),
    );
  }
}
