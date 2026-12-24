// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_point_public_access_block_configuration.dart';
import 'access_point_vpc_configuration.dart';

/// {@template pulumi_s3_access_point_access_point_args_doc}
/// The set of arguments for AccessPoint.
/// {@endtemplate}
/// {@macro pulumi_s3_access_point_access_point_args_doc}
class const AccessPointArgs({
  /// AWS account ID for the owner of the bucket for which you want to create an access point. Defaults to automatically determined account ID of the AWS provider.
  final pulumi.Input<String?>? accountId,

  /// Name of an AWS Partition S3 General Purpose Bucket or the ARN of S3 on Outposts Bucket that you want to associate this access point with.
  required final pulumi.Input<String> bucket,

  /// AWS account ID associated with the S3 bucket associated with this access point.
  final pulumi.Input<String?>? bucketAccountId,

  /// Name you want to assign to this access point. See the [AWS documentation](https://docs.aws.amazon.com/AmazonS3/latest/userguide/creating-access-points.html?icmpid=docs_amazons3_console#access-points-names) for naming conditions.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Valid JSON document that specifies the policy that you want to apply to this access point. Removing `policy` from your configuration or setting `policy` to null or an empty string (i.e., `policy = ""`) _will not_ delete the policy since it could have been set by `aws.s3control.AccessPointPolicy`. To remove the `policy`, set it to `"{}"` (an empty JSON document).
  final pulumi.Input<String?>? policy,

  /// Configuration block to manage the `PublicAccessBlock` configuration that you want to apply to this Amazon S3 bucket. You can enable the configuration options in any combination. Detailed below.
  final pulumi.Input<AccessPointPublicAccessBlockConfiguration?>?
  publicAccessBlockConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the bucket. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration block to restrict access to this access point to requests from the specified VPC. Required for S3 on Outposts. Detailed below.
  final pulumi.Input<AccessPointVpcConfiguration?>? vpcConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucket': bucket,
      'bucketAccountId': ?bucketAccountId,
      'name': ?name,
      'policy': ?policy,
      'publicAccessBlockConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPointPublicAccessBlockConfiguration,
            Map<String, dynamic>
          >(publicAccessBlockConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'vpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPointVpcConfiguration,
            Map<String, dynamic>
          >(vpcConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      bucketAccountId: pulumi.decodeOptionalInput(
        map['bucketAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      publicAccessBlockConfiguration: pulumi.decodeOptionalObjectInput(
        map['publicAccessBlockConfiguration'],
        AccessPointPublicAccessBlockConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpcConfiguration'],
        AccessPointVpcConfiguration.fromMap,
      ),
    );
  }
}
