// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_point_posix_user.dart';
import 'access_point_root_directory.dart';

/// Input properties used for looking up and filtering AccessPoint resources.
class const AccessPointState({
  /// ARN of the access point.
  final pulumi.Input<String?>? arn,

  /// ARN of the file system.
  final pulumi.Input<String?>? fileSystemArn,

  /// ID of the file system for which the access point is intended.
  final pulumi.Input<String?>? fileSystemId,
  final pulumi.Input<String?>? ownerId,

  /// Operating system user and group applied to all file system requests made using the access point. Detailed below.
  final pulumi.Input<AccessPointPosixUser?>? posixUser,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Directory on the Amazon EFS file system that the access point provides access to. Detailed below.
  final pulumi.Input<AccessPointRootDirectory?>? rootDirectory,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'fileSystemArn': ?fileSystemArn,
      'fileSystemId': ?fileSystemId,
      'ownerId': ?ownerId,
      'posixUser':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPointPosixUser,
            Map<String, dynamic>
          >(posixUser, (value) => value.toMap()),
      'region': ?region,
      'rootDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            AccessPointRootDirectory,
            Map<String, dynamic>
          >(rootDirectory, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      fileSystemArn: pulumi.decodeOptionalInput(
        map['fileSystemArn'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      posixUser: pulumi.decodeOptionalObjectInput(
        map['posixUser'],
        AccessPointPosixUser.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootDirectory: pulumi.decodeOptionalObjectInput(
        map['rootDirectory'],
        AccessPointRootDirectory.fromMap,
      ),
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
