// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AccessGrantsInstance resources.
class const AccessGrantsInstanceState({
  /// ARN of the S3 Access Grants instance.
  final pulumi.Input<String?>? accessGrantsInstanceArn,

  /// Unique ID of the S3 Access Grants instance.
  final pulumi.Input<String?>? accessGrantsInstanceId,

  /// AWS account ID for the S3 Access Grants instance. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? accountId,

  /// ARN of the AWS IAM Identity Center instance application; a subresource of the original Identity Center instance.
  final pulumi.Input<String?>? identityCenterApplicationArn,

  /// ARN of the AWS IAM Identity Center instance associated with the S3 Access Grants instance.
  final pulumi.Input<String?>? identityCenterArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessGrantsInstanceArn': ?accessGrantsInstanceArn,
      'accessGrantsInstanceId': ?accessGrantsInstanceId,
      'accountId': ?accountId,
      'identityCenterApplicationArn': ?identityCenterApplicationArn,
      'identityCenterArn': ?identityCenterArn,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessGrantsInstanceArn: pulumi.decodeOptionalInput(
        map['accessGrantsInstanceArn'],
        pulumi.decodeString,
      ),
      accessGrantsInstanceId: pulumi.decodeOptionalInput(
        map['accessGrantsInstanceId'],
        pulumi.decodeString,
      ),
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      identityCenterApplicationArn: pulumi.decodeOptionalInput(
        map['identityCenterApplicationArn'],
        pulumi.decodeString,
      ),
      identityCenterArn: pulumi.decodeOptionalInput(
        map['identityCenterArn'],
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
