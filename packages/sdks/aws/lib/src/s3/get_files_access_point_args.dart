// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_files_access_point_posix_user.dart';
import 'get_files_access_point_root_directory.dart';

/// {@template pulumi_s3_get_files_access_point_get_files_access_point_args_doc}
/// Arguments for getFilesAccessPoint.
/// {@endtemplate}
/// {@macro pulumi_s3_get_files_access_point_get_files_access_point_args_doc}
class const GetFilesAccessPointArgs({
  /// Access point ID.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> id,

  /// POSIX user configuration. See `posixUser` below.
  final pulumi.Input<List<GetFilesAccessPointPosixUser>?>? posixUsers,

  /// Region where this resource is [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Root directory configuration. See `rootDirectory` below.
  final pulumi.Input<List<GetFilesAccessPointRootDirectory>?>? rootDirectories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'posixUsers':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFilesAccessPointPosixUser>,
            List<Map<String, dynamic>>
          >(
            posixUsers,
            (value) =>
                pulumi.Input.encodeList<
                  GetFilesAccessPointPosixUser,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'rootDirectories':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFilesAccessPointRootDirectory>,
            List<Map<String, dynamic>>
          >(
            rootDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  GetFilesAccessPointRootDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      posixUsers: pulumi.decodeOptionalInput(
        map['posixUsers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFilesAccessPointPosixUser.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rootDirectories: pulumi.decodeOptionalInput(
        map['rootDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFilesAccessPointRootDirectory.fromMap,
        ),
      ),
    );
  }
}
