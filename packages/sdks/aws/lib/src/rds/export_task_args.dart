// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_task_timeouts.dart';

/// {@template pulumi_rds_export_task_export_task_args_doc}
/// The set of arguments for ExportTask.
/// {@endtemplate}
/// {@macro pulumi_rds_export_task_export_task_args_doc}
class const ExportTaskArgs({
  /// Data to be exported from the snapshot. If this parameter is not provided, all the snapshot data is exported. Valid values are documented in the [AWS StartExportTask API documentation](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_StartExportTask.html#API_StartExportTask_RequestParameters).
  final pulumi.Input<List<String>?>? exportOnlies,

  /// Unique identifier for the snapshot export task.
  required final pulumi.Input<String> exportTaskIdentifier,

  /// ARN of the IAM role to use for writing to the Amazon S3 bucket.
  required final pulumi.Input<String> iamRoleArn,

  /// ID of the Amazon Web Services KMS key to use to encrypt the snapshot.
  required final pulumi.Input<String> kmsKeyId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the Amazon S3 bucket to export the snapshot to.
  required final pulumi.Input<String> s3BucketName,

  /// Amazon S3 bucket prefix to use as the file name and path of the exported snapshot.
  final pulumi.Input<String?>? s3Prefix,

  /// ARN of the snapshot to export.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> sourceArn,
  final pulumi.Input<ExportTaskTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exportOnlies': ?exportOnlies,
      'exportTaskIdentifier': exportTaskIdentifier,
      'iamRoleArn': iamRoleArn,
      'kmsKeyId': kmsKeyId,
      'region': ?region,
      's3BucketName': s3BucketName,
      's3Prefix': ?s3Prefix,
      'sourceArn': sourceArn,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ExportTaskTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exportOnlies: pulumi.decodeOptionalInput(
        map['exportOnlies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exportTaskIdentifier: pulumi.decodeInput(
        map['exportTaskIdentifier'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeInput(map['iamRoleArn'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3BucketName: pulumi.decodeInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3Prefix: pulumi.decodeOptionalInput(
        map['s3Prefix'],
        pulumi.decodeString,
      ),
      sourceArn: pulumi.decodeInput(map['sourceArn'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ExportTaskTimeouts.fromMap,
      ),
    );
  }
}
