// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_upgrade_spec_response.dart';
import 'node_image_selection_response.dart';

/// The update to be applied to the ManagedClusters.
class const ManagedClusterUpdateResponse({
  /// The node image upgrade to be applied to the target nodes in update run.
  final pulumi.Input<NodeImageSelectionResponse?>? nodeImageSelection,

  /// The upgrade to apply to the ManagedClusters.
  required final pulumi.Input<ManagedClusterUpgradeSpecResponse> upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeImageSelection':
          ?pulumi.Input.mapOptionalInputValue<
            NodeImageSelectionResponse,
            Map<String, dynamic>
          >(nodeImageSelection, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            ManagedClusterUpgradeSpecResponse,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeImageSelection: pulumi.decodeOptionalObjectInput(
        map['nodeImageSelection'],
        NodeImageSelectionResponse.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        ManagedClusterUpgradeSpecResponse.fromMap,
      ),
    );
  }
}
