// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fsx_open_zfs_file_system_protocol.dart';

/// Input properties used for looking up and filtering FsxOpenZfsFileSystem resources.
class const FsxOpenZfsFileSystemState({
  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// The time that the FSx for openzfs location was created.
  final pulumi.Input<String?>? creationTime,

  /// ARN for the FSx for OpenZfs file system.
  final pulumi.Input<String?>? fsxFilesystemArn,

  /// The type of protocol that DataSync uses to access your file system. See below.
  final pulumi.Input<FsxOpenZfsFileSystemProtocol?>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARNs of the security groups that are to use to configure the FSx for openzfs file system.
  final pulumi.Input<List<String>?>? securityGroupArns,

  /// Subdirectory to perform actions as source or destination. Must start with `/fsx`.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The URL of the FSx for openzfs location that was described.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'fsxFilesystemArn': ?fsxFilesystemArn,
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            FsxOpenZfsFileSystemProtocol,
            Map<String, dynamic>
          >(protocol, (value) => value.toMap()),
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
      protocol: pulumi.decodeOptionalObjectInput(
        map['protocol'],
        FsxOpenZfsFileSystemProtocol.fromMap,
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
