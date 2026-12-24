// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_update_strategy_stage.dart';

/// Input properties used for looking up and filtering FleetUpdateStrategy resources.
class const FleetUpdateStrategyState({
  /// The ID of the Fleet Manager. Changing this forces a new Kubernetes Fleet Update Strategy to be created.
  final pulumi.Input<String?>? kubernetesFleetManagerId,

  /// The name which should be used for this Kubernetes Fleet Update Strategy. Changing this forces a new Kubernetes Fleet Update Strategy to be created.
  final pulumi.Input<String?>? name,

  /// One or more `stage` blocks as defined below.
  final pulumi.Input<List<FleetUpdateStrategyStage>?>? stages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetesFleetManagerId': ?kubernetesFleetManagerId,
      'name': ?name,
      'stages':
          ?pulumi.Input.mapOptionalInputValue<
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
      kubernetesFleetManagerId: pulumi.decodeOptionalInput(
        map['kubernetesFleetManagerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      stages: pulumi.decodeOptionalInput(
        map['stages'],
        (value) =>
            pulumi.decodeObjectList(value, FleetUpdateStrategyStage.fromMap),
      ),
    );
  }
}
