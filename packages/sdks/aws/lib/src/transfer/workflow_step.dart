// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_step_copy_step_details.dart';
import 'workflow_step_custom_step_details.dart';
import 'workflow_step_decrypt_step_details.dart';
import 'workflow_step_delete_step_details.dart';
import 'workflow_step_tag_step_details.dart';

class const WorkflowStep({
  /// Details for a step that performs a file copy. See `copyStepDetails` Block below.
  final pulumi.Input<WorkflowStepCopyStepDetails?>? copyStepDetails,

  /// Details for a step that invokes a lambda function. See `customStepDetails` Block below.
  final pulumi.Input<WorkflowStepCustomStepDetails?>? customStepDetails,

  /// Details for a step that decrypts the file. See `decryptStepDetails` Block below.
  final pulumi.Input<WorkflowStepDecryptStepDetails?>? decryptStepDetails,

  /// Details for a step that deletes the file. See `deleteStepDetails` Block below.
  final pulumi.Input<WorkflowStepDeleteStepDetails?>? deleteStepDetails,

  /// Details for a step that creates one or more tags. See `tagStepDetails` Block below.
  final pulumi.Input<WorkflowStepTagStepDetails?>? tagStepDetails,

  /// Step type. Valid values are `COPY`, `CUSTOM`, `DECRYPT`, `DELETE`, and `TAG`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowStepCopyStepDetails,
            Map<String, dynamic>
          >(copyStepDetails, (value) => value.toMap()),
      'customStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowStepCustomStepDetails,
            Map<String, dynamic>
          >(customStepDetails, (value) => value.toMap()),
      'decryptStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowStepDecryptStepDetails,
            Map<String, dynamic>
          >(decryptStepDetails, (value) => value.toMap()),
      'deleteStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowStepDeleteStepDetails,
            Map<String, dynamic>
          >(deleteStepDetails, (value) => value.toMap()),
      'tagStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowStepTagStepDetails,
            Map<String, dynamic>
          >(tagStepDetails, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyStepDetails: pulumi.decodeOptionalObjectInput(
        map['copyStepDetails'],
        WorkflowStepCopyStepDetails.fromMap,
      ),
      customStepDetails: pulumi.decodeOptionalObjectInput(
        map['customStepDetails'],
        WorkflowStepCustomStepDetails.fromMap,
      ),
      decryptStepDetails: pulumi.decodeOptionalObjectInput(
        map['decryptStepDetails'],
        WorkflowStepDecryptStepDetails.fromMap,
      ),
      deleteStepDetails: pulumi.decodeOptionalObjectInput(
        map['deleteStepDetails'],
        WorkflowStepDeleteStepDetails.fromMap,
      ),
      tagStepDetails: pulumi.decodeOptionalObjectInput(
        map['tagStepDetails'],
        WorkflowStepTagStepDetails.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
