// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LocationFsxWindows resources.
class const LocationFsxWindowsState({
  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// The time that the FSx for Windows location was created.
  final pulumi.Input<String?>? creationTime,

  /// The name of the Windows domain that the FSx for Windows server belongs to.
  final pulumi.Input<String?>? domain,

  /// ARN for the FSx for Windows file system.
  final pulumi.Input<String?>? fsxFilesystemArn,

  /// The password of the user who has the permissions to access files and folders in the FSx for Windows file system.
  final pulumi.Input<String?>? password,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARNs of the security groups that are to use to configure the FSx for Windows file system.
  final pulumi.Input<List<String>?>? securityGroupArns,

  /// Subdirectory to perform actions as source or destination.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The URL of the FSx for Windows location that was described.
  final pulumi.Input<String?>? uri,

  /// The user who has the permissions to access files and folders in the FSx for Windows file system.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'domain': ?domain,
      'fsxFilesystemArn': ?fsxFilesystemArn,
      'password': ?password,
      'region': ?region,
      'securityGroupArns': ?securityGroupArns,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      fsxFilesystemArn: pulumi.decodeOptionalInput(
        map['fsxFilesystemArn'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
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
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
