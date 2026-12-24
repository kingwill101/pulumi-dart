// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'recovery_plan_properties.dart';

/// {@template pulumi_azureresiliencemanagement_recovery_plan_args_doc}
/// The set of arguments for RecoveryPlan.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_recovery_plan_args_doc}
class const RecoveryPlanArgs({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The resource-specific properties for this resource.
  final pulumi.Input<RecoveryPlanProperties?>? properties,

  /// The name of the recovery orchestration plan.
  final pulumi.Input<String?>? recoveryPlanName,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            RecoveryPlanProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'recoveryPlanName': ?recoveryPlanName,
      'serviceGroupName': serviceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        RecoveryPlanProperties.fromMap,
      ),
      recoveryPlanName: pulumi.decodeOptionalInput(
        map['recoveryPlanName'],
        pulumi.decodeString,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
