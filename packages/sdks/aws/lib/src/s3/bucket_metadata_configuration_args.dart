// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_metadata_configuration_metadata_configuration.dart';
import 'bucket_metadata_configuration_timeouts.dart';

/// {@template pulumi_s3_bucket_metadata_configuration_bucket_metadata_configuration_args_doc}
/// The set of arguments for BucketMetadataConfiguration.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_metadata_configuration_bucket_metadata_configuration_args_doc}
class const BucketMetadataConfigurationArgs({
  /// General purpose bucket that you want to create the metadata configuration for.
  required final pulumi.Input<String> bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Metadata configuration. See `metadataConfiguration` Block for details.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<BucketMetadataConfigurationMetadataConfiguration>
  metadataConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<BucketMetadataConfigurationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'metadataConfiguration':
          pulumi.Input.mapInputValue<
            BucketMetadataConfigurationMetadataConfiguration,
            Map<String, dynamic>
          >(metadataConfiguration, (value) => value.toMap()),
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            BucketMetadataConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      metadataConfiguration: pulumi.decodeObjectInput(
        map['metadataConfiguration'],
        BucketMetadataConfigurationMetadataConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        BucketMetadataConfigurationTimeouts.fromMap,
      ),
    );
  }
}
