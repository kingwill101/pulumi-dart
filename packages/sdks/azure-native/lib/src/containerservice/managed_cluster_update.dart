// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_upgrade_spec.dart';
import 'node_image_selection.dart';

/// The update to be applied to the ManagedClusters.
class const ManagedClusterUpdate({
  /// The node image upgrade to be applied to the target nodes in update run.
  final pulumi.Input<NodeImageSelection?>? nodeImageSelection,

  /// The upgrade to apply to the ManagedClusters.
  required final pulumi.Input<ManagedClusterUpgradeSpec> upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeImageSelection':
          ?pulumi.Input.mapOptionalInputValue<
            NodeImageSelection,
            Map<String, dynamic>
          >(nodeImageSelection, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            ManagedClusterUpgradeSpec,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeImageSelection: pulumi.decodeOptionalObjectInput(
        map['nodeImageSelection'],
        NodeImageSelection.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        ManagedClusterUpgradeSpec.fromMap,
      ),
    );
  }
}
