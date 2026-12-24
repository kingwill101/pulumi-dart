// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_files_access_point_posix_user.dart';
import 'get_files_access_point_root_directory.dart';

/// Result data returned by getFilesAccessPoint.
class const GetFilesAccessPointResult({
  /// ARN of the access point.
  final String? arn,

  /// File system ID.
  final String? fileSystemId,
  final String? id,

  /// Access point name.
  final String? name,

  /// AWS account ID of the owner.
  final String? ownerId,

  /// POSIX user configuration. See `posixUser` below.
  final List<GetFilesAccessPointPosixUser>? posixUsers,
  final String? region,

  /// Root directory configuration. See `rootDirectory` below.
  final List<GetFilesAccessPointRootDirectory>? rootDirectories,

  /// Access point status.
  final String? status,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'fileSystemId': ?fileSystemId,
      'id': ?id,
      'name': ?name,
      'ownerId': ?ownerId,
      'posixUsers': ?switch (posixUsers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFilesAccessPointPosixUser,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'rootDirectories': ?switch (rootDirectories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFilesAccessPointRootDirectory,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      fileSystemId: pulumi.decodeOptional(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      posixUsers: pulumi.decodeOptional(
        map['posixUsers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFilesAccessPointPosixUser.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootDirectories: pulumi.decodeOptional(
        map['rootDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFilesAccessPointRootDirectory.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
