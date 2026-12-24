// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataQualityJobDefinitionDataQualityJobOutputConfigMonitoringOutputsS3Output({
  /// The local path to the Amazon S3 storage location where Amazon SageMaker AI saves the results of a monitoring job. LocalPath is an absolute path for the output data. Defaults to `/opt/ml/processing/output`.
  final pulumi.Input<String?>? localPath,

  /// Whether to upload the results of the monitoring job continuously or after the job completes. Valid values are `Continuous` or `EndOfJob`
  final pulumi.Input<String?>? s3UploadMode,

  /// A URI that identifies the Amazon S3 storage location where Amazon SageMaker AI saves the results of a monitoring job.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localPath': ?localPath,
      's3UploadMode': ?s3UploadMode,
      's3Uri': s3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
      s3UploadMode: pulumi.decodeOptionalInput(
        map['s3UploadMode'],
        pulumi.decodeString,
      ),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
