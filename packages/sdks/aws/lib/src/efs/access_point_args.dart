// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_point_posix_user.dart';
import 'access_point_root_directory.dart';

/// {@template pulumi_efs_access_point_access_point_args_doc}
/// The set of arguments for AccessPoint.
/// {@endtemplate}
/// {@macro pulumi_efs_access_point_access_point_args_doc}
class const AccessPointArgs({
  /// ID of the file system for which the access point is intended.
  required final pulumi.Input<String> fileSystemId,

  /// Operating system user and group applied to all file system requests made using the access point. Detailed below.
  final pulumi.Input<AccessPointPosixUser?>? posixUser,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Directory on the Amazon EFS file system that the access point provides access to. Detailed below.
  final pulumi.Input<AccessPointRootDirectory?>? rootDirectory,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemId': fileSystemId,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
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
    );
  }
}
