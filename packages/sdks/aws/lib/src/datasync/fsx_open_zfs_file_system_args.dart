// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fsx_open_zfs_file_system_protocol.dart';

/// {@template pulumi_datasync_fsx_open_zfs_file_system_fsx_open_zfs_file_system_args_doc}
/// The set of arguments for FsxOpenZfsFileSystem.
/// {@endtemplate}
/// {@macro pulumi_datasync_fsx_open_zfs_file_system_fsx_open_zfs_file_system_args_doc}
class const FsxOpenZfsFileSystemArgs({
  /// ARN for the FSx for OpenZfs file system.
  required final pulumi.Input<String> fsxFilesystemArn,

  /// The type of protocol that DataSync uses to access your file system. See below.
  required final pulumi.Input<FsxOpenZfsFileSystemProtocol> protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARNs of the security groups that are to use to configure the FSx for openzfs file system.
  required final pulumi.Input<List<String>> securityGroupArns,

  /// Subdirectory to perform actions as source or destination. Must start with `/fsx`.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fsxFilesystemArn': fsxFilesystemArn,
      'protocol':
          pulumi.Input.mapInputValue<
            FsxOpenZfsFileSystemProtocol,
            Map<String, dynamic>
          >(protocol, (value) => value.toMap()),
      'region': ?region,
      'securityGroupArns': securityGroupArns,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsxFilesystemArn: pulumi.decodeInput(
        map['fsxFilesystemArn'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeObjectInput(
        map['protocol'],
        FsxOpenZfsFileSystemProtocol.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupArns: pulumi.decodeInput(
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
    );
  }
}
