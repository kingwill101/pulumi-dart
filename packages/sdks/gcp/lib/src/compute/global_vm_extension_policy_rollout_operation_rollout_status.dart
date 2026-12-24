// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_vm_extension_policy_rollout_operation_rollout_status_current_rollout.dart';
import 'global_vm_extension_policy_rollout_operation_rollout_status_previous_rollout.dart';

class const GlobalVmExtensionPolicyRolloutOperationRolloutStatus({
  /// The current rollouts for the latest version of the resource.
  final pulumi.Input<
    List<GlobalVmExtensionPolicyRolloutOperationRolloutStatusCurrentRollout>?
  >?
  currentRollouts,

  /// Rollout status of the previous rollout.
  final pulumi.Input<
    List<GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRollout>?
  >?
  previousRollouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentRollouts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GlobalVmExtensionPolicyRolloutOperationRolloutStatusCurrentRollout
            >,
            List<Map<String, dynamic>>
          >(
            currentRollouts,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalVmExtensionPolicyRolloutOperationRolloutStatusCurrentRollout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'previousRollouts':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRollout
            >,
            List<Map<String, dynamic>>
          >(
            previousRollouts,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRollout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentRollouts: pulumi.decodeOptionalInput(
        map['currentRollouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GlobalVmExtensionPolicyRolloutOperationRolloutStatusCurrentRollout
              .fromMap,
        ),
      ),
      previousRollouts: pulumi.decodeOptionalInput(
        map['previousRollouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GlobalVmExtensionPolicyRolloutOperationRolloutStatusPreviousRollout
              .fromMap,
        ),
      ),
    );
  }
}
