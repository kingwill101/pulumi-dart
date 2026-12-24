// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_task_timeouts.dart';

/// Input properties used for looking up and filtering ExportTask resources.
class const ExportTaskState({
  /// Data to be exported from the snapshot. If this parameter is not provided, all the snapshot data is exported. Valid values are documented in the [AWS StartExportTask API documentation](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_StartExportTask.html#API_StartExportTask_RequestParameters).
  final pulumi.Input<List<String>?>? exportOnlies,

  /// Unique identifier for the snapshot export task.
  final pulumi.Input<String?>? exportTaskIdentifier,

  /// Reason the export failed, if it failed.
  final pulumi.Input<String?>? failureCause,

  /// ARN of the IAM role to use for writing to the Amazon S3 bucket.
  final pulumi.Input<String?>? iamRoleArn,

  /// ID of the Amazon Web Services KMS key to use to encrypt the snapshot.
  final pulumi.Input<String?>? kmsKeyId,

  /// Progress of the snapshot export task as a percentage.
  final pulumi.Input<int?>? percentProgress,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the Amazon S3 bucket to export the snapshot to.
  final pulumi.Input<String?>? s3BucketName,

  /// Amazon S3 bucket prefix to use as the file name and path of the exported snapshot.
  final pulumi.Input<String?>? s3Prefix,

  /// Time that the snapshot was created.
  final pulumi.Input<String?>? snapshotTime,

  /// ARN of the snapshot to export.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? sourceArn,

  /// Type of source for the export.
  final pulumi.Input<String?>? sourceType,

  /// Status of the export task.
  final pulumi.Input<String?>? status,

  /// Time that the snapshot export task completed.
  final pulumi.Input<String?>? taskEndTime,

  /// Time that the snapshot export task started.
  final pulumi.Input<String?>? taskStartTime,
  final pulumi.Input<ExportTaskTimeouts?>? timeouts,

  /// Warning about the snapshot export task, if any.
  final pulumi.Input<String?>? warningMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportOnlies': ?exportOnlies,
      'exportTaskIdentifier': ?exportTaskIdentifier,
      'failureCause': ?failureCause,
      'iamRoleArn': ?iamRoleArn,
      'kmsKeyId': ?kmsKeyId,
      'percentProgress': ?percentProgress,
      'region': ?region,
      's3BucketName': ?s3BucketName,
      's3Prefix': ?s3Prefix,
      'snapshotTime': ?snapshotTime,
      'sourceArn': ?sourceArn,
      'sourceType': ?sourceType,
      'status': ?status,
      'taskEndTime': ?taskEndTime,
      'taskStartTime': ?taskStartTime,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ExportTaskTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'warningMessage': ?warningMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportOnlies: pulumi.decodeOptionalInput(
        map['exportOnlies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exportTaskIdentifier: pulumi.decodeOptionalInput(
        map['exportTaskIdentifier'],
        pulumi.decodeString,
      ),
      failureCause: pulumi.decodeOptionalInput(
        map['failureCause'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      percentProgress: pulumi.decodeOptionalInput(
        map['percentProgress'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3BucketName: pulumi.decodeOptionalInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3Prefix: pulumi.decodeOptionalInput(
        map['s3Prefix'],
        pulumi.decodeString,
      ),
      snapshotTime: pulumi.decodeOptionalInput(
        map['snapshotTime'],
        pulumi.decodeString,
      ),
      sourceArn: pulumi.decodeOptionalInput(
        map['sourceArn'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      taskEndTime: pulumi.decodeOptionalInput(
        map['taskEndTime'],
        pulumi.decodeString,
      ),
      taskStartTime: pulumi.decodeOptionalInput(
        map['taskStartTime'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ExportTaskTimeouts.fromMap,
      ),
      warningMessage: pulumi.decodeOptionalInput(
        map['warningMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
