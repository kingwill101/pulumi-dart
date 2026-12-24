// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_update_run_managed_cluster_update.dart';
import 'fleet_update_run_stage.dart';

/// {@template pulumi_containerservice_fleet_update_run_fleet_update_run_args_doc}
/// The set of arguments for FleetUpdateRun.
/// {@endtemplate}
/// {@macro pulumi_containerservice_fleet_update_run_fleet_update_run_args_doc}
class const FleetUpdateRunArgs({
  /// The ID of the Fleet Update Strategy. Only one of `fleetUpdateStrategyId` or `stage` can be specified.
  final pulumi.Input<String?>? fleetUpdateStrategyId,

  /// The ID of the Fleet Manager. Changing this forces a new Kubernetes Fleet Update Run to be created.
  required final pulumi.Input<String> kubernetesFleetManagerId,

  /// A `managedClusterUpdate` block as defined below.
  required final pulumi.Input<FleetUpdateRunManagedClusterUpdate>
  managedClusterUpdate,

  /// The name which should be used for this Kubernetes Fleet Update Run. Changing this forces a new Kubernetes Fleet Update Run to be created.
  final pulumi.Input<String?>? name,

  /// One or more `stage` blocks as defined below. Only one of `stage` or `fleetUpdateStrategyId` can be specified.
  final pulumi.Input<List<FleetUpdateRunStage>?>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetUpdateStrategyId': ?fleetUpdateStrategyId,
      'kubernetesFleetManagerId': kubernetesFleetManagerId,
      'managedClusterUpdate':
          pulumi.Input.mapInputValue<
            FleetUpdateRunManagedClusterUpdate,
            Map<String, dynamic>
          >(managedClusterUpdate, (value) => value.toMap()),
      'name': ?name,
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
            List<FleetUpdateRunStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<
                  FleetUpdateRunStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetUpdateStrategyId: pulumi.decodeOptionalInput(
        map['fleetUpdateStrategyId'],
        pulumi.decodeString,
      ),
      kubernetesFleetManagerId: pulumi.decodeInput(
        map['kubernetesFleetManagerId'],
        pulumi.decodeString,
      ),
      managedClusterUpdate: pulumi.decodeObjectInput(
        map['managedClusterUpdate'],
        FleetUpdateRunManagedClusterUpdate.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) => pulumi.decodeObjectList(value, FleetUpdateRunStage.fromMap),
      ),
    );
  }
}
