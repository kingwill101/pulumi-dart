// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_recovery_plan_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_recovery_plan_args_doc}
/// The set of arguments for ReplicationRecoveryPlan.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_recovery_plan_args_doc}
class const ReplicationRecoveryPlanArgs({
  /// Recovery plan creation properties.
  required final pulumi.Input<CreateRecoveryPlanInputProperties> properties,

  /// Recovery plan name.
  final pulumi.Input<String?>? recoveryPlanName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            CreateRecoveryPlanInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'recoveryPlanName': ?recoveryPlanName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(
        map['properties'],
        CreateRecoveryPlanInputProperties.fromMap,
      ),
      recoveryPlanName: pulumi.decodeOptionalInput(
        map['recoveryPlanName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
