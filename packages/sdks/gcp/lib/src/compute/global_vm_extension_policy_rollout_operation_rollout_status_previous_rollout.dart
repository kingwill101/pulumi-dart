// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_vm_extension_policy_rollout_operation_rollout_status_previous_rollout_location_rollout_status.dart';

class const GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRollout({
  /// The rollout status for each location.
  final pulumi.Input<
    List<
      GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRolloutLocationRolloutStatus
    >?
  >?
  locationRolloutStatuses,

  /// The name of the rollout.
  final pulumi.Input<String?>? rollout,

  /// The name of the rollout plan.
  final pulumi.Input<String?>? rolloutPlan,

  /// The overall state of the rollout.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationRolloutStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRolloutLocationRolloutStatus
            >,
            List<Map<String, dynamic>>
          >(
            locationRolloutStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRolloutLocationRolloutStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rollout': ?rollout,
      'rolloutPlan': ?rolloutPlan,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationRolloutStatuses: pulumi.decodeOptionalInput(
        map['locationRolloutStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRolloutLocationRolloutStatus
              .fromMap,
        ),
      ),
      rollout: pulumi.decodeOptionalInput(map['rollout'], pulumi.decodeString),
      rolloutPlan: pulumi.decodeOptionalInput(
        map['rolloutPlan'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
