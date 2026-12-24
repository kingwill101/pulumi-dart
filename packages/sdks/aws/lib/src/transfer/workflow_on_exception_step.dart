// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_on_exception_step_copy_step_details.dart';
import 'workflow_on_exception_step_custom_step_details.dart';
import 'workflow_on_exception_step_decrypt_step_details.dart';
import 'workflow_on_exception_step_delete_step_details.dart';
import 'workflow_on_exception_step_tag_step_details.dart';

class const WorkflowOnExceptionStep({
  /// Details for a step that performs a file copy. See `copyStepDetails` Block below.
  final pulumi.Input<WorkflowOnExceptionStepCopyStepDetails?>? copyStepDetails,

  /// Details for a step that invokes a lambda function. See `customStepDetails` Block below.
  final pulumi.Input<WorkflowOnExceptionStepCustomStepDetails?>?
  customStepDetails,

  /// Details for a step that decrypts the file. See `decryptStepDetails` Block below.
  final pulumi.Input<WorkflowOnExceptionStepDecryptStepDetails?>?
  decryptStepDetails,

  /// Details for a step that deletes the file. See `deleteStepDetails` Block below.
  final pulumi.Input<WorkflowOnExceptionStepDeleteStepDetails?>?
  deleteStepDetails,

  /// Details for a step that creates one or more tags. See `tagStepDetails` Block below.
  final pulumi.Input<WorkflowOnExceptionStepTagStepDetails?>? tagStepDetails,

  /// Step type. Valid values are `COPY`, `CUSTOM`, `DECRYPT`, `DELETE`, and `TAG`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowOnExceptionStepCopyStepDetails,
            Map<String, dynamic>
          >(copyStepDetails, (value) => value.toMap()),
      'customStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowOnExceptionStepCustomStepDetails,
            Map<String, dynamic>
          >(customStepDetails, (value) => value.toMap()),
      'decryptStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowOnExceptionStepDecryptStepDetails,
            Map<String, dynamic>
          >(decryptStepDetails, (value) => value.toMap()),
      'deleteStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowOnExceptionStepDeleteStepDetails,
            Map<String, dynamic>
          >(deleteStepDetails, (value) => value.toMap()),
      'tagStepDetails':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowOnExceptionStepTagStepDetails,
            Map<String, dynamic>
          >(tagStepDetails, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyStepDetails: pulumi.decodeOptionalObjectInput(
        map['copyStepDetails'],
        WorkflowOnExceptionStepCopyStepDetails.fromMap,
      ),
      customStepDetails: pulumi.decodeOptionalObjectInput(
        map['customStepDetails'],
        WorkflowOnExceptionStepCustomStepDetails.fromMap,
      ),
      decryptStepDetails: pulumi.decodeOptionalObjectInput(
        map['decryptStepDetails'],
        WorkflowOnExceptionStepDecryptStepDetails.fromMap,
      ),
      deleteStepDetails: pulumi.decodeOptionalObjectInput(
        map['deleteStepDetails'],
        WorkflowOnExceptionStepDeleteStepDetails.fromMap,
      ),
      tagStepDetails: pulumi.decodeOptionalObjectInput(
        map['tagStepDetails'],
        WorkflowOnExceptionStepTagStepDetails.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
