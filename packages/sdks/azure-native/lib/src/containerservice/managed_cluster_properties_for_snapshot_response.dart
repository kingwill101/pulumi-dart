// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_skuresponse.dart';
import 'network_profile_for_snapshot_response.dart';

/// managed cluster properties for snapshot, these properties are read only.
class const ManagedClusterPropertiesForSnapshotResponse({
  /// Whether the cluster has enabled Kubernetes Role-Based Access Control or not.
  final pulumi.Input<bool?>? enableRbac,

  /// The current kubernetes version.
  final pulumi.Input<String?>? kubernetesVersion,

  /// The current network profile.
  required final pulumi.Input<NetworkProfileForSnapshotResponse> networkProfile,

  /// The current managed cluster sku.
  final pulumi.Input<ManagedClusterSKUResponse?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableRbac': ?enableRbac,
      'kubernetesVersion': ?kubernetesVersion,
      'networkProfile':
          pulumi.Input.mapInputValue<
            NetworkProfileForSnapshotResponse,
            Map<String, dynamic>
          >(networkProfile, (value) => value.toMap()),
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterSKUResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableRbac: pulumi.decodeOptionalInput(
        map['enableRbac'],
        pulumi.decodeBool,
      ),
      kubernetesVersion: pulumi.decodeOptionalInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
      networkProfile: pulumi.decodeObjectInput(
        map['networkProfile'],
        NetworkProfileForSnapshotResponse.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        ManagedClusterSKUResponse.fromMap,
      ),
    );
  }
}
