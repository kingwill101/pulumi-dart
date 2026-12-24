// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_run_strategy.dart';

/// {@template pulumi_containerservice_fleet_update_strategy_args_doc}
/// The set of arguments for FleetUpdateStrategy.
/// {@endtemplate}
/// {@macro pulumi_containerservice_fleet_update_strategy_args_doc}
class const FleetUpdateStrategyArgs({
  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Defines the update sequence of the clusters.
  required final pulumi.Input<UpdateRunStrategy> strategy,

  /// The name of the UpdateStrategy resource.
  final pulumi.Input<String?>? updateStrategyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'resourceGroupName': resourceGroupName,
      'strategy':
          pulumi.Input.mapInputValue<UpdateRunStrategy, Map<String, dynamic>>(
            strategy,
            (value) => value.toMap(),
          ),
      'updateStrategyName': ?updateStrategyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      strategy: pulumi.decodeObjectInput(
        map['strategy'],
        UpdateRunStrategy.fromMap,
      ),
      updateStrategyName: pulumi.decodeOptionalInput(
        map['updateStrategyName'],
        pulumi.decodeString,
      ),
    );
  }
}
