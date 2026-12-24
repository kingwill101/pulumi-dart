// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LocationFsxLustre resources.
class const LocationFsxLustreState({
  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// The time that the FSx for Lustre location was created.
  final pulumi.Input<String?>? creationTime,

  /// ARN for the FSx for Lustre file system.
  final pulumi.Input<String?>? fsxFilesystemArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARNs of the security groups that are to use to configure the FSx for Lustre file system.
  final pulumi.Input<List<String>?>? securityGroupArns,

  /// Subdirectory to perform actions as source or destination.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The URL of the FSx for Lustre location that was described.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'fsxFilesystemArn': ?fsxFilesystemArn,
      'region': ?region,
      'securityGroupArns': ?securityGroupArns,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      fsxFilesystemArn: pulumi.decodeOptionalInput(
        map['fsxFilesystemArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupArns: pulumi.decodeOptionalInput(
        map['securityGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subdirectory: pulumi.decodeOptionalInput(
        map['subdirectory'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
