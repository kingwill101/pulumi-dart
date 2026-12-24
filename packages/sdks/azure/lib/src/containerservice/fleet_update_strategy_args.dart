// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_update_strategy_stage.dart';

/// {@template pulumi_containerservice_fleet_update_strategy_fleet_update_strategy_args_doc}
/// The set of arguments for FleetUpdateStrategy.
/// {@endtemplate}
/// {@macro pulumi_containerservice_fleet_update_strategy_fleet_update_strategy_args_doc}
class const FleetUpdateStrategyArgs({
  /// The ID of the Fleet Manager. Changing this forces a new Kubernetes Fleet Update Strategy to be created.
  required final pulumi.Input<String> kubernetesFleetManagerId,

  /// The name which should be used for this Kubernetes Fleet Update Strategy. Changing this forces a new Kubernetes Fleet Update Strategy to be created.
  final pulumi.Input<String?>? name,

  /// One or more `stage` blocks as defined below.
  required final pulumi.Input<List<FleetUpdateStrategyStage>> stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesFleetManagerId': kubernetesFleetManagerId,
      'name': ?name,
      'stages':
          pulumi.Input.mapInputValue<
            List<FleetUpdateStrategyStage>,
            List<Map<String, dynamic>>
          >(
            stages,
            (value) =>
                pulumi.Input.encodeList<
                  FleetUpdateStrategyStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetesFleetManagerId: pulumi.decodeInput(
        map['kubernetesFleetManagerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      stages: pulumi.decodeInput(
        map['stages'],
        (value) =>
            pulumi.decodeObjectList(value, FleetUpdateStrategyStage.fromMap),
      ),
    );
  }
}
