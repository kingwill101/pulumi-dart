// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_export_incremental_export_specification.dart';

/// Input properties used for looking up and filtering TableExport resources.
class const TableExportState({
  /// ARN of the Table Export.
  final pulumi.Input<String?>? arn,

  /// Billable size of the table export.
  final pulumi.Input<int?>? billedSizeInBytes,

  /// Time at which the export task completed.
  final pulumi.Input<String?>? endTime,

  /// Format for the exported data. Valid values are: `DYNAMODB_JSON`, `ION`. See the [AWS Documentation](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/S3DataExport.Output.html#S3DataExport.Output_Data) for more information on these export formats. Default is `DYNAMODB_JSON`.
  final pulumi.Input<String?>? exportFormat,

  /// Status of the export - export can be in one of the following states `IN_PROGRESS`, `COMPLETED`, or `FAILED`.
  final pulumi.Input<String?>? exportStatus,

  /// Time in RFC3339 format from which to export table data. The table export will be a snapshot of the table's state at this point in time. Omitting this value will result in a snapshot from the current time.
  final pulumi.Input<String?>? exportTime,

  /// Whether to execute as a full export or incremental export. Valid values are: `FULL_EXPORT`, `INCREMENTAL_EXPORT`. Defaults to `FULL_EXPORT`. If `INCREMENTAL_EXPORT` is provided, the `incrementalExportSpecification` argument must also be provided.
  /// `incrementalExportSpecification` - (Optional, Forces new resource) Parameters specific to an incremental export. See `incrementalExportSpecification` Block for details.
  final pulumi.Input<String?>? exportType,
  final pulumi.Input<TableExportIncrementalExportSpecification?>?
  incrementalExportSpecification,

  /// Number of items exported.
  final pulumi.Input<int?>? itemCount,

  /// Name of the manifest file for the export task. See the [AWS Documentation](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/S3DataExport.Output.html#S3DataExport.Output_Manifest) for more information on this manifest file.
  final pulumi.Input<String?>? manifestFilesS3Key,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the Amazon S3 bucket to export the snapshot to. See the [AWS Documentation](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/S3DataExport_Requesting.html#S3DataExport_Requesting_Permissions) for information on how configure this S3 bucket.
  final pulumi.Input<String?>? s3Bucket,

  /// ID of the AWS account that owns the bucket the export will be stored in.
  final pulumi.Input<String?>? s3BucketOwner,

  /// Amazon S3 bucket prefix to use as the file name and path of the exported snapshot.
  final pulumi.Input<String?>? s3Prefix,

  /// Type of encryption used on the bucket where export data will be stored. Valid values are: `AES256`, `KMS`.
  final pulumi.Input<String?>? s3SseAlgorithm,

  /// ID of the AWS KMS managed key used to encrypt the S3 bucket where export data will be stored (if applicable).
  final pulumi.Input<String?>? s3SseKmsKeyId,

  /// Time at which the export task began.
  final pulumi.Input<String?>? startTime,

  /// ARN associated with the table to export.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? tableArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'billedSizeInBytes': ?billedSizeInBytes,
      'endTime': ?endTime,
      'exportFormat': ?exportFormat,
      'exportStatus': ?exportStatus,
      'exportTime': ?exportTime,
      'exportType': ?exportType,
      'incrementalExportSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            TableExportIncrementalExportSpecification,
            Map<String, dynamic>
          >(incrementalExportSpecification, (value) => value.toMap()),
      'itemCount': ?itemCount,
      'manifestFilesS3Key': ?manifestFilesS3Key,
      'region': ?region,
      's3Bucket': ?s3Bucket,
      's3BucketOwner': ?s3BucketOwner,
      's3Prefix': ?s3Prefix,
      's3SseAlgorithm': ?s3SseAlgorithm,
      's3SseKmsKeyId': ?s3SseKmsKeyId,
      'startTime': ?startTime,
      'tableArn': ?tableArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      billedSizeInBytes: pulumi.decodeOptionalInput(
        map['billedSizeInBytes'],
        pulumi.decodeInt,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      exportFormat: pulumi.decodeOptionalInput(
        map['exportFormat'],
        pulumi.decodeString,
      ),
      exportStatus: pulumi.decodeOptionalInput(
        map['exportStatus'],
        pulumi.decodeString,
      ),
      exportTime: pulumi.decodeOptionalInput(
        map['exportTime'],
        pulumi.decodeString,
      ),
      exportType: pulumi.decodeOptionalInput(
        map['exportType'],
        pulumi.decodeString,
      ),
      incrementalExportSpecification: pulumi.decodeOptionalObjectInput(
        map['incrementalExportSpecification'],
        TableExportIncrementalExportSpecification.fromMap,
      ),
      itemCount: pulumi.decodeOptionalInput(map['itemCount'], pulumi.decodeInt),
      manifestFilesS3Key: pulumi.decodeOptionalInput(
        map['manifestFilesS3Key'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Bucket: pulumi.decodeOptionalInput(
        map['s3Bucket'],
        pulumi.decodeString,
      ),
      s3BucketOwner: pulumi.decodeOptionalInput(
        map['s3BucketOwner'],
        pulumi.decodeString,
      ),
      s3Prefix: pulumi.decodeOptionalInput(
        map['s3Prefix'],
        pulumi.decodeString,
      ),
      s3SseAlgorithm: pulumi.decodeOptionalInput(
        map['s3SseAlgorithm'],
        pulumi.decodeString,
      ),
      s3SseKmsKeyId: pulumi.decodeOptionalInput(
        map['s3SseKmsKeyId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      tableArn: pulumi.decodeOptionalInput(
        map['tableArn'],
        pulumi.decodeString,
      ),
    );
  }
}
