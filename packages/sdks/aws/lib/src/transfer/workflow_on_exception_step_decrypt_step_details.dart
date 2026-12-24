// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_on_exception_step_decrypt_step_details_destination_file_location.dart';

class const WorkflowOnExceptionStepDecryptStepDetails({
  /// Location for the file being copied. Use `${Transfer:username}` in this field to parametrize the destination prefix by username. See `destinationFileLocation` Block below.
  final pulumi.Input<
    WorkflowOnExceptionStepDecryptStepDetailsDestinationFileLocation?
  >?
  destinationFileLocation,

  /// Name of the step, used as an identifier.
  final pulumi.Input<String?>? name,

  /// Flag that indicates whether or not to overwrite an existing file of the same name. The default is `FALSE`. Valid values are `TRUE` and `FALSE`.
  final pulumi.Input<String?>? overwriteExisting,

  /// File to use as input to the workflow step: either the output from the previous step, or the originally uploaded file for the workflow. Enter `${previous.file}` to use the previous file as the input. In this case, this workflow step uses the output file from the previous workflow step as input. This is the default value. Enter `${original.file}` to use the originally-uploaded file location as input for this step.
  final pulumi.Input<String?>? sourceFileLocation,

  /// Type of encryption used. Currently, this value must be `"PGP"`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationFileLocation':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowOnExceptionStepDecryptStepDetailsDestinationFileLocation,
            Map<String, dynamic>
          >(destinationFileLocation, (value) => value.toMap()),
      'name': ?name,
      'overwriteExisting': ?overwriteExisting,
      'sourceFileLocation': ?sourceFileLocation,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationFileLocation: pulumi.decodeOptionalObjectInput(
        map['destinationFileLocation'],
        WorkflowOnExceptionStepDecryptStepDetailsDestinationFileLocation
            .fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overwriteExisting: pulumi.decodeOptionalInput(
        map['overwriteExisting'],
        pulumi.decodeString,
      ),
      sourceFileLocation: pulumi.decodeOptionalInput(
        map['sourceFileLocation'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
