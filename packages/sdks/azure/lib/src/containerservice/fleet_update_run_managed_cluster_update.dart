// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_update_run_managed_cluster_update_node_image_selection.dart';
import 'fleet_update_run_managed_cluster_update_upgrade.dart';

class const FleetUpdateRunManagedClusterUpdate({
  /// A `nodeImageSelection` block as defined below.
  final pulumi.Input<FleetUpdateRunManagedClusterUpdateNodeImageSelection?>?
  nodeImageSelection,

  /// A `upgrade` block as defined below.
  required final pulumi.Input<FleetUpdateRunManagedClusterUpdateUpgrade>
  upgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeImageSelection':
          ?pulumi.Input.mapOptionalInputValue<
            FleetUpdateRunManagedClusterUpdateNodeImageSelection,
            Map<String, dynamic>
          >(nodeImageSelection, (value) => value.toMap()),
      'upgrade':
          pulumi.Input.mapInputValue<
            FleetUpdateRunManagedClusterUpdateUpgrade,
            Map<String, dynamic>
          >(upgrade, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeImageSelection: pulumi.decodeOptionalObjectInput(
        map['nodeImageSelection'],
        FleetUpdateRunManagedClusterUpdateNodeImageSelection.fromMap,
      ),
      upgrade: pulumi.decodeObjectInput(
        map['upgrade'],
        FleetUpdateRunManagedClusterUpdateUpgrade.fromMap,
      ),
    );
  }
}
