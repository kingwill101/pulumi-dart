// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_table_integration_encryption.dart';
import 's3_table_integration_timeouts.dart';

/// Input properties used for looking up and filtering S3TableIntegration resources.
class const S3TableIntegrationState({
  /// ARN of the S3 Table integration.
  final pulumi.Input<String?>? arn,

  /// ARN of the S3 Table bucket where CloudWatch data is stored. AWS automatically creates a bucket named `_aws-cloudwatch_` if one does not already exist.
  final pulumi.Input<String?>? destinationTableBucketArn,

  /// Encryption configuration block. Documented below.
  final pulumi.Input<S3TableIntegrationEncryption?>? encryption,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role that grants the S3 Table integration permissions to access necessary resources.
  final pulumi.Input<String?>? roleArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<S3TableIntegrationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'destinationTableBucketArn': ?destinationTableBucketArn,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            S3TableIntegrationEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            S3TableIntegrationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      destinationTableBucketArn: pulumi.decodeOptionalInput(
        map['destinationTableBucketArn'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        S3TableIntegrationEncryption.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        S3TableIntegrationTimeouts.fromMap,
      ),
    );
  }
}
