// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_vm_extension_policy_rollout_operation_rollout_input.dart';
import 'global_vm_extension_policy_rollout_operation_rollout_status.dart';

class const GlobalVmExtensionPolicyRolloutOperation({
  /// Rollout input settings.
  /// Structure is documented below.
  required final pulumi.Input<
    GlobalVmExtensionPolicyRolloutOperationRolloutInput
  >
  rolloutInput,

  /// (Output)
  /// Rollout status.
  /// Structure is documented below.
  final pulumi.Input<
    List<GlobalVmExtensionPolicyRolloutOperationRolloutStatus>?
  >?
  rolloutStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rolloutInput':
          pulumi.Input.mapInputValue<
            GlobalVmExtensionPolicyRolloutOperationRolloutInput,
            Map<String, dynamic>
          >(rolloutInput, (value) => value.toMap()),
      'rolloutStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<GlobalVmExtensionPolicyRolloutOperationRolloutStatus>,
            List<Map<String, dynamic>>
          >(
            rolloutStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  GlobalVmExtensionPolicyRolloutOperationRolloutStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rolloutInput: pulumi.decodeObjectInput(
        map['rolloutInput'],
        GlobalVmExtensionPolicyRolloutOperationRolloutInput.fromMap,
      ),
      rolloutStatuses: pulumi.decodeOptionalInput(
        map['rolloutStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GlobalVmExtensionPolicyRolloutOperationRolloutStatus.fromMap,
        ),
      ),
    );
  }
}
