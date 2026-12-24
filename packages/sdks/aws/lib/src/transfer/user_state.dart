// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_home_directory_mapping.dart';
import 'user_posix_profile.dart';

/// Input properties used for looking up and filtering User resources.
class const UserState({
  /// ARN of Transfer User
  final pulumi.Input<String?>? arn,

  /// Landing directory (folder) for a user when they log in to the server using their SFTP client.  It should begin with a `/`.  The first item in the path is the name of the home bucket (accessible as `${Transfer:HomeBucket}` in the policy) and the rest is the home directory (accessible as `${Transfer:HomeDirectory}` in the policy). For example, `/example-bucket-1234/username` would set the home bucket to `example-bucket-1234` and the home directory to `username`.
  final pulumi.Input<String?>? homeDirectory,

  /// Logical directory mappings that specify what S3 paths and keys should be visible to your user and how you want to make them visible. See `homeDirectoryMappings` Block below.
  final pulumi.Input<List<UserHomeDirectoryMapping>?>? homeDirectoryMappings,

  /// Type of landing directory (folder) you mapped for your users' home directory. Valid values are `PATH` and `LOGICAL`.
  final pulumi.Input<String?>? homeDirectoryType,

  /// IAM JSON policy document that scopes down user access to portions of their Amazon S3 bucket. IAM variables you can use inside this policy include `${Transfer:UserName}`, `${Transfer:HomeDirectory}`, and `${Transfer:HomeBucket}`. Since the IAM variable syntax matches Terraform's interpolation syntax, they must be escaped inside Terraform configuration strings (`$${Transfer:UserName}`).  These are evaluated on-the-fly when navigating the bucket.
  final pulumi.Input<String?>? policy,

  /// Full POSIX identity, including user ID (Uid), group ID (Gid), and any secondary groups IDs (SecondaryGids), that controls your users' access to your Amazon EFS file systems. See `posixProfile` Block below.
  final pulumi.Input<UserPosixProfile?>? posixProfile,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM role that allows the service to control your user’s access to your Amazon S3 bucket.
  final pulumi.Input<String?>? role,

  /// Server ID of the Transfer Server (e.g., `s-12345678`)
  final pulumi.Input<String?>? serverId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Name used for log in to your SFTP server.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'homeDirectory': ?homeDirectory,
      'homeDirectoryMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserHomeDirectoryMapping>,
            List<Map<String, dynamic>>
          >(
            homeDirectoryMappings,
            (value) =>
                pulumi.Input.encodeList<
                  UserHomeDirectoryMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'homeDirectoryType': ?homeDirectoryType,
      'policy': ?policy,
      'posixProfile':
          ?pulumi.Input.mapOptionalInputValue<
            UserPosixProfile,
            Map<String, dynamic>
          >(posixProfile, (value) => value.toMap()),
      'region': ?region,
      'role': ?role,
      'serverId': ?serverId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      homeDirectory: pulumi.decodeOptionalInput(
        map['homeDirectory'],
        pulumi.decodeString,
      ),
      homeDirectoryMappings: pulumi.decodeOptionalInput(
        map['homeDirectoryMappings'],
        (value) =>
            pulumi.decodeObjectList(value, UserHomeDirectoryMapping.fromMap),
      ),
      homeDirectoryType: pulumi.decodeOptionalInput(
        map['homeDirectoryType'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      posixProfile: pulumi.decodeOptionalObjectInput(
        map['posixProfile'],
        UserPosixProfile.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      serverId: pulumi.decodeOptionalInput(
        map['serverId'],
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
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
