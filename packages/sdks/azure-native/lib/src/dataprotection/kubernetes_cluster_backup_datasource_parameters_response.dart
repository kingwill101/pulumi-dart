// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespaced_name_resource_response.dart';

/// Parameters for Kubernetes Cluster Backup Datasource
class const KubernetesClusterBackupDatasourceParametersResponse({
  /// Gets or sets the backup hook references. This property sets the hook reference to be executed during backup.
  final pulumi.Input<List<NamespacedNameResourceResponse>?>?
  backupHookReferences,

  /// Gets or sets the exclude namespaces property. This property sets the namespaces to be excluded during backup.
  final pulumi.Input<List<String>?>? excludedNamespaces,

  /// Gets or sets the exclude resource types property. This property sets the resource types to be excluded during backup.
  final pulumi.Input<List<String>?>? excludedResourceTypes,

  /// Gets or sets the include cluster resources property. This property if enabled will include cluster scope resources during backup.
  required final pulumi.Input<bool> includeClusterScopeResources,

  /// Gets or sets the include namespaces property. This property sets the namespaces to be included during backup.
  final pulumi.Input<List<String>?>? includedNamespaces,

  /// Gets or sets the include resource types property. This property sets the resource types to be included during backup.
  final pulumi.Input<List<String>?>? includedResourceTypes,

  /// Gets or sets the include volume types property. This property sets the volume types to be included during backup.
  final pulumi.Input<List<String>?>? includedVolumeTypes,

  /// Gets or sets the LabelSelectors property. This property sets the resource with such label selectors to be included during backup.
  final pulumi.Input<List<String>?>? labelSelectors,

  /// Type of the specific object - used for deserializing
  /// Expected value is 'KubernetesClusterBackupDatasourceParameters'.
  required final pulumi.Input<String> objectType,

  /// Gets or sets the volume snapshot property. This property if enabled will take volume snapshots during backup.
  required final pulumi.Input<bool> snapshotVolumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupHookReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<NamespacedNameResourceResponse>,
            List<Map<String, dynamic>>
          >(
            backupHookReferences,
            (value) =>
                pulumi.Input.encodeList<
                  NamespacedNameResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludedNamespaces': ?excludedNamespaces,
      'excludedResourceTypes': ?excludedResourceTypes,
      'includeClusterScopeResources': includeClusterScopeResources,
      'includedNamespaces': ?includedNamespaces,
      'includedResourceTypes': ?includedResourceTypes,
      'includedVolumeTypes': ?includedVolumeTypes,
      'labelSelectors': ?labelSelectors,
      'objectType': objectType,
      'snapshotVolumes': snapshotVolumes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupHookReferences: pulumi.decodeOptionalInput(
        map['backupHookReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          NamespacedNameResourceResponse.fromMap,
        ),
      ),
      excludedNamespaces: pulumi.decodeOptionalInput(
        map['excludedNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedResourceTypes: pulumi.decodeOptionalInput(
        map['excludedResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeClusterScopeResources: pulumi.decodeInput(
        map['includeClusterScopeResources'],
        pulumi.decodeBool,
      ),
      includedNamespaces: pulumi.decodeOptionalInput(
        map['includedNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedResourceTypes: pulumi.decodeOptionalInput(
        map['includedResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedVolumeTypes: pulumi.decodeOptionalInput(
        map['includedVolumeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labelSelectors: pulumi.decodeOptionalInput(
        map['labelSelectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      snapshotVolumes: pulumi.decodeInput(
        map['snapshotVolumes'],
        pulumi.decodeBool,
      ),
    );
  }
}
