// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServiceLinkedRole resources.
class const ServiceLinkedRoleState({
  /// ARN specifying the role.
  final pulumi.Input<String?>? arn,

  /// The AWS service to which this role is attached. You use a string similar to a URL but without the `http://` in front. For example: `elasticbeanstalk.amazonaws.com`. To find the full list of services that support service-linked roles, check [the docs](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_aws-services-that-work-with-iam.html).
  final pulumi.Input<String?>? awsServiceName,

  /// The creation date of the IAM role.
  final pulumi.Input<String?>? createDate,

  /// Additional string appended to the role name. Not all AWS services support custom suffixes.
  final pulumi.Input<String?>? customSuffix,

  /// The description of the role.
  final pulumi.Input<String?>? description,

  /// The name of the role.
  final pulumi.Input<String?>? name,

  /// The path of the role.
  final pulumi.Input<String?>? path,

  /// Key-value mapping of tags for the IAM role. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The stable and unique string identifying the role.
  final pulumi.Input<String?>? uniqueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsServiceName': ?awsServiceName,
      'createDate': ?createDate,
      'customSuffix': ?customSuffix,
      'description': ?description,
      'name': ?name,
      'path': ?path,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uniqueId': ?uniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsServiceName: pulumi.decodeOptionalInput(
        map['awsServiceName'],
        pulumi.decodeString,
      ),
      createDate: pulumi.decodeOptionalInput(
        map['createDate'],
        pulumi.decodeString,
      ),
      customSuffix: pulumi.decodeOptionalInput(
        map['customSuffix'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uniqueId: pulumi.decodeOptionalInput(
        map['uniqueId'],
        pulumi.decodeString,
      ),
    );
  }
}
