// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_container_properties.dart';

/// AzStackHCI cluster properties.
class const AzStackHCIClusterProperties({
  /// Gets or sets the AzStackHCICluster FQDN name.
  required final pulumi.Input<String> clusterName,

  /// Gets or sets the AzStackHCICluster resource name.
  required final pulumi.Input<String> resourceName,

  /// Gets or sets the Storage account name.
  required final pulumi.Input<String> storageAccountName,

  /// Gets or sets the list of AzStackHCICluster Storage Container.
  required final pulumi.Input<List<StorageContainerProperties>>
  storageContainers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'resourceName': resourceName,
      'storageAccountName': storageAccountName,
      'storageContainers':
          pulumi.Input.mapInputValue<
            List<StorageContainerProperties>,
            List<Map<String, dynamic>>
          >(
            storageContainers,
            (value) =>
                pulumi.Input.encodeList<
                  StorageContainerProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageContainers: pulumi.decodeInput(
        map['storageContainers'],
        (value) =>
            pulumi.decodeObjectList(value, StorageContainerProperties.fromMap),
      ),
    );
  }
}
