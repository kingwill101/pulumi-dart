// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupInstanceKubernetesClusterBackupDatasourceParameters({
  /// Whether to include cluster scope resources during backup. Default to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? clusterScopedResourcesEnabled,

  /// Specifies the namespaces to be excluded during backup. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? excludedNamespaces,

  /// Specifies the resource types to be excluded during backup. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? excludedResourceTypes,

  /// Specifies the namespaces to be included during backup. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? includedNamespaces,

  /// Specifies the resource types to be included during backup. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? includedResourceTypes,

  /// Specifies the resources with such label selectors to be included during backup. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? labelSelectors,

  /// Whether to take volume snapshots during backup. Default to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? volumeSnapshotEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterScopedResourcesEnabled': ?clusterScopedResourcesEnabled,
      'excludedNamespaces': ?excludedNamespaces,
      'excludedResourceTypes': ?excludedResourceTypes,
      'includedNamespaces': ?includedNamespaces,
      'includedResourceTypes': ?includedResourceTypes,
      'labelSelectors': ?labelSelectors,
      'volumeSnapshotEnabled': ?volumeSnapshotEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterScopedResourcesEnabled: pulumi.decodeOptionalInput(
        map['clusterScopedResourcesEnabled'],
        pulumi.decodeBool,
      ),
      excludedNamespaces: pulumi.decodeOptionalInput(
        map['excludedNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedResourceTypes: pulumi.decodeOptionalInput(
        map['excludedResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedNamespaces: pulumi.decodeOptionalInput(
        map['includedNamespaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedResourceTypes: pulumi.decodeOptionalInput(
        map['includedResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labelSelectors: pulumi.decodeOptionalInput(
        map['labelSelectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      volumeSnapshotEnabled: pulumi.decodeOptionalInput(
        map['volumeSnapshotEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
