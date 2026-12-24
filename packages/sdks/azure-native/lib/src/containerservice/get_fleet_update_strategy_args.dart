// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_fleet_update_strategy_args_doc}
/// Arguments for getFleetUpdateStrategy.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_fleet_update_strategy_args_doc}
class const GetFleetUpdateStrategyArgs({
  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the UpdateStrategy resource.
  required final pulumi.Input<String> updateStrategyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'resourceGroupName': resourceGroupName,
      'updateStrategyName': updateStrategyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      updateStrategyName: pulumi.decodeInput(
        map['updateStrategyName'],
        pulumi.decodeString,
      ),
    );
  }
}
