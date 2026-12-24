// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_get_bucket_replication_configuration_get_bucket_replication_configuration_args_doc}
/// Arguments for getBucketReplicationConfiguration.
/// {@endtemplate}
/// {@macro pulumi_s3_get_bucket_replication_configuration_get_bucket_replication_configuration_args_doc}
class const GetBucketReplicationConfigurationArgs({
  /// Name of the bucket to get the replication configuration for.
  required final pulumi.Input<String> bucket,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
