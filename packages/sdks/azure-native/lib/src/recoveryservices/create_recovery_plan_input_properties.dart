// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recovery_plan_a2_ainput.dart';
import 'recovery_plan_group.dart';

/// Recovery plan creation properties.
class const CreateRecoveryPlanInputProperties({
  /// The failover deployment model.
  final pulumi.Input<dynamic>? failoverDeploymentModel,

  /// The recovery plan groups.
  required final pulumi.Input<List<RecoveryPlanGroup>> groups,

  /// The primary fabric Id.
  required final pulumi.Input<String> primaryFabricId,

  /// The provider specific input.
  final pulumi.Input<List<RecoveryPlanA2AInput>?>? providerSpecificInput,

  /// The recovery fabric Id.
  required final pulumi.Input<String> recoveryFabricId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failoverDeploymentModel': ?failoverDeploymentModel,
      'groups':
          pulumi.Input.mapInputValue<
            List<RecoveryPlanGroup>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'primaryFabricId': primaryFabricId,
      'providerSpecificInput':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecoveryPlanA2AInput>,
            List<Map<String, dynamic>>
          >(
            providerSpecificInput,
            (value) =>
                pulumi.Input.encodeList<
                  RecoveryPlanA2AInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recoveryFabricId': recoveryFabricId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failoverDeploymentModel: pulumi.decodeOptionalInput(
        map['failoverDeploymentModel'],
        (value) => value,
      ),
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeObjectList(value, RecoveryPlanGroup.fromMap),
      ),
      primaryFabricId: pulumi.decodeInput(
        map['primaryFabricId'],
        pulumi.decodeString,
      ),
      providerSpecificInput: pulumi.decodeOptionalInput(
        map['providerSpecificInput'],
        (value) => pulumi.decodeObjectList(value, RecoveryPlanA2AInput.fromMap),
      ),
      recoveryFabricId: pulumi.decodeInput(
        map['recoveryFabricId'],
        pulumi.decodeString,
      ),
    );
  }
}
