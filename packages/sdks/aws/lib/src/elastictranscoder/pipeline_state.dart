// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_content_config.dart';
import 'pipeline_content_config_permission.dart';
import 'pipeline_notifications.dart';
import 'pipeline_thumbnail_config.dart';
import 'pipeline_thumbnail_config_permission.dart';

/// Input properties used for looking up and filtering Pipeline resources.
class const PipelineState({
  /// The ARN of the Elastictranscoder pipeline.
  final pulumi.Input<String?>? arn,

  /// KMS key that you want to use with this pipeline.
  final pulumi.Input<String?>? awsKmsKeyArn,

  /// The ContentConfig object specifies information about the Amazon S3 bucket in which you want Elastic Transcoder to save transcoded files and playlists. (documented below)
  final pulumi.Input<PipelineContentConfig?>? contentConfig,

  /// The permissions for the `contentConfig` object. (documented below)
  final pulumi.Input<List<PipelineContentConfigPermission>?>?
  contentConfigPermissions,

  /// The Amazon S3 bucket in which you saved the media files that you want to transcode and the graphics that you want to use as watermarks.
  final pulumi.Input<String?>? inputBucket,

  /// The name of the pipeline. Maximum 40 characters
  final pulumi.Input<String?>? name,

  /// The Amazon Simple Notification Service (Amazon SNS) topic that you want to notify to report job status. (documented below)
  final pulumi.Input<PipelineNotifications?>? notifications,

  /// The Amazon S3 bucket in which you want Elastic Transcoder to save the transcoded files.
  final pulumi.Input<String?>? outputBucket,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM ARN for the role that you want Elastic Transcoder to use to transcode jobs for this pipeline.
  final pulumi.Input<String?>? role,

  /// The ThumbnailConfig object specifies information about the Amazon S3 bucket in which you want Elastic Transcoder to save thumbnail files. (documented below)
  final pulumi.Input<PipelineThumbnailConfig?>? thumbnailConfig,

  /// The permissions for the `thumbnailConfig` object. (documented below)
  ///
  /// See ["Create Pipeline"](http://docs.aws.amazon.com/elastictranscoder/latest/developerguide/create-pipeline.html) in the AWS docs for reference.
  ///
  /// The `contentConfig` object specifies information about the Amazon S3 bucket in
  /// which you want Elastic Transcoder to save transcoded files and playlists: which
  /// bucket to use, and the storage class that you want to assign to the files. If
  /// you specify values for `contentConfig`, you must also specify values for
  /// `thumbnailConfig`. If you specify values for `contentConfig` and
  /// `thumbnailConfig`, omit the `outputBucket` object.
  final pulumi.Input<List<PipelineThumbnailConfigPermission>?>?
  thumbnailConfigPermissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsKmsKeyArn': ?awsKmsKeyArn,
      'contentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineContentConfig,
            Map<String, dynamic>
          >(contentConfig, (value) => value.toMap()),
      'contentConfigPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineContentConfigPermission>,
            List<Map<String, dynamic>>
          >(
            contentConfigPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineContentConfigPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputBucket': ?inputBucket,
      'name': ?name,
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineNotifications,
            Map<String, dynamic>
          >(notifications, (value) => value.toMap()),
      'outputBucket': ?outputBucket,
      'region': ?region,
      'role': ?role,
      'thumbnailConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineThumbnailConfig,
            Map<String, dynamic>
          >(thumbnailConfig, (value) => value.toMap()),
      'thumbnailConfigPermissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipelineThumbnailConfigPermission>,
            List<Map<String, dynamic>>
          >(
            thumbnailConfigPermissions,
            (value) =>
                pulumi.Input.encodeList<
                  PipelineThumbnailConfigPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsKmsKeyArn: pulumi.decodeOptionalInput(
        map['awsKmsKeyArn'],
        pulumi.decodeString,
      ),
      contentConfig: pulumi.decodeOptionalObjectInput(
        map['contentConfig'],
        PipelineContentConfig.fromMap,
      ),
      contentConfigPermissions: pulumi.decodeOptionalInput(
        map['contentConfigPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineContentConfigPermission.fromMap,
        ),
      ),
      inputBucket: pulumi.decodeOptionalInput(
        map['inputBucket'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptionalObjectInput(
        map['notifications'],
        PipelineNotifications.fromMap,
      ),
      outputBucket: pulumi.decodeOptionalInput(
        map['outputBucket'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      thumbnailConfig: pulumi.decodeOptionalObjectInput(
        map['thumbnailConfig'],
        PipelineThumbnailConfig.fromMap,
      ),
      thumbnailConfigPermissions: pulumi.decodeOptionalInput(
        map['thumbnailConfigPermissions'],
        (value) => pulumi.decodeObjectList(
          value,
          PipelineThumbnailConfigPermission.fromMap,
        ),
      ),
    );
  }
}
