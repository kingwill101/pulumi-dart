// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccessGrantsLocation resources.
class const AccessGrantsLocationState({
  /// ARN of the S3 Access Grants location.
  final pulumi.Input<String?>? accessGrantsLocationArn,

  /// Unique ID of the S3 Access Grants location.
  final pulumi.Input<String?>? accessGrantsLocationId,

  /// AWS account ID for the S3 Access Grants location. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? accountId,

  /// ARN of the IAM role that S3 Access Grants should use when fulfilling runtime access requests to the location.
  final pulumi.Input<String?>? iamRoleArn,

  /// Default S3 URI `s3://` or the URI to a custom location, a specific bucket or prefix.
  final pulumi.Input<String?>? locationScope,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGrantsLocationArn': ?accessGrantsLocationArn,
      'accessGrantsLocationId': ?accessGrantsLocationId,
      'accountId': ?accountId,
      'iamRoleArn': ?iamRoleArn,
      'locationScope': ?locationScope,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGrantsLocationArn: pulumi.decodeOptionalInput(
        map['accessGrantsLocationArn'],
        pulumi.decodeString,
      ),
      accessGrantsLocationId: pulumi.decodeOptionalInput(
        map['accessGrantsLocationId'],
        pulumi.decodeString,
      ),
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      locationScope: pulumi.decodeOptionalInput(
        map['locationScope'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
