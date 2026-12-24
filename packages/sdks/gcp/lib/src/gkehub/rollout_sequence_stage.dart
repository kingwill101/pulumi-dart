// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rollout_sequence_stage_cluster_selector.dart';

class const RolloutSequenceStage({
  /// Filter to select a subset of clusters from the specified Fleet projects.
  /// If not specified, all clusters in the fleet projects are selected.
  /// Structure is documented below.
  final pulumi.Input<RolloutSequenceStageClusterSelector?>? clusterSelector,

  /// List of Fleet projects to select the clusters from.
  /// Expected format: projects/{project}
  required final pulumi.Input<List<String>> fleetProjects,

  /// Soak time after upgrading all the clusters in the stage.
  /// Has to be specified in seconds, minutes, hours or days.
  final pulumi.Input<String?>? soakDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSelector':
          ?pulumi.Input.mapOptionalInputValue<
            RolloutSequenceStageClusterSelector,
            Map<String, dynamic>
          >(clusterSelector, (value) => value.toMap()),
      'fleetProjects': fleetProjects,
      'soakDuration': ?soakDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSelector: pulumi.decodeOptionalObjectInput(
        map['clusterSelector'],
        RolloutSequenceStageClusterSelector.fromMap,
      ),
      fleetProjects: pulumi.decodeInput(
        map['fleetProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      soakDuration: pulumi.decodeOptionalInput(
        map['soakDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
