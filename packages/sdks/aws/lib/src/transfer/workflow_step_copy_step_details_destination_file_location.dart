// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_step_copy_step_details_destination_file_location_efs_file_location.dart';
import 'workflow_step_copy_step_details_destination_file_location_s3_file_location.dart';

class const WorkflowStepCopyStepDetailsDestinationFileLocation({
  /// Details for the EFS file being copied. See `efsFileLocation` Block below.
  final pulumi.Input<
    WorkflowStepCopyStepDetailsDestinationFileLocationEfsFileLocation?
  >?
  efsFileLocation,

  /// Details for the S3 file being copied. See `s3FileLocation` Block below.
  final pulumi.Input<
    WorkflowStepCopyStepDetailsDestinationFileLocationS3FileLocation?
  >?
  s3FileLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'efsFileLocation':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowStepCopyStepDetailsDestinationFileLocationEfsFileLocation,
            Map<String, dynamic>
          >(efsFileLocation, (value) => value.toMap()),
      's3FileLocation':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowStepCopyStepDetailsDestinationFileLocationS3FileLocation,
            Map<String, dynamic>
          >(s3FileLocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      efsFileLocation: pulumi.decodeOptionalObjectInput(
        map['efsFileLocation'],
        WorkflowStepCopyStepDetailsDestinationFileLocationEfsFileLocation
            .fromMap,
      ),
      s3FileLocation: pulumi.decodeOptionalObjectInput(
        map['s3FileLocation'],
        WorkflowStepCopyStepDetailsDestinationFileLocationS3FileLocation
            .fromMap,
      ),
    );
  }
}
