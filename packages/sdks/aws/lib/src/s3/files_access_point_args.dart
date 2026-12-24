// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'files_access_point_posix_user.dart';
import 'files_access_point_root_directory.dart';
import 'files_access_point_timeouts.dart';

/// {@template pulumi_s3_files_access_point_files_access_point_args_doc}
/// The set of arguments for FilesAccessPoint.
/// {@endtemplate}
/// {@macro pulumi_s3_files_access_point_files_access_point_args_doc}
class const FilesAccessPointArgs({
  /// File system ID. Changing this value forces replacement.
  required final pulumi.Input<String> fileSystemId,

  /// POSIX user configuration. See `posixUser` below. Changing this value forces replacement.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<FilesAccessPointPosixUser>?>? posixUsers,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Root directory configuration. See `rootDirectory` below. Changing this value forces replacement.
  final pulumi.Input<List<FilesAccessPointRootDirectory>?>? rootDirectories,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<FilesAccessPointTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemId': fileSystemId,
      'posixUsers':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilesAccessPointPosixUser>,
            List<Map<String, dynamic>>
          >(
            posixUsers,
            (value) =>
                pulumi.Input.encodeList<
                  FilesAccessPointPosixUser,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'rootDirectories':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilesAccessPointRootDirectory>,
            List<Map<String, dynamic>>
          >(
            rootDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  FilesAccessPointRootDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FilesAccessPointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      posixUsers: pulumi.decodeOptionalInput(
        map['posixUsers'],
        (value) =>
            pulumi.decodeObjectList(value, FilesAccessPointPosixUser.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootDirectories: pulumi.decodeOptionalInput(
        map['rootDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          FilesAccessPointRootDirectory.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FilesAccessPointTimeouts.fromMap,
      ),
    );
  }
}
