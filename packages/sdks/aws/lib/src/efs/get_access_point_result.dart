// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_point_posix_user.dart';
import 'get_access_point_root_directory.dart';

/// Result data returned by getAccessPoint.
class const GetAccessPointResult({
  final String? accessPointId,

  /// ARN of the file system.
  final String? arn,

  /// ARN of the file system.
  final String? fileSystemArn,

  /// ID of the file system for which the access point is intended.
  final String? fileSystemId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ownerId,

  /// Single element list containing operating system user and group applied to all file system requests made using the access point.
  final List<GetAccessPointPosixUser>? posixUsers,
  final String? region,

  /// Single element list containing information on the directory on the Amazon EFS file system that the access point provides access to.
  final List<GetAccessPointRootDirectory>? rootDirectories,

  /// Key-value mapping of resource tags.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointId': ?accessPointId,
      'arn': ?arn,
      'fileSystemArn': ?fileSystemArn,
      'fileSystemId': ?fileSystemId,
      'id': ?id,
      'ownerId': ?ownerId,
      'posixUsers': ?switch (posixUsers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccessPointPosixUser,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'rootDirectories': ?switch (rootDirectories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccessPointRootDirectory,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointId: pulumi.decodeOptional(
        map['accessPointId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      fileSystemArn: pulumi.decodeOptional(
        map['fileSystemArn'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptional(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      posixUsers: pulumi.decodeOptional(
        map['posixUsers'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccessPointPosixUser.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootDirectories: pulumi.decodeOptional(
        map['rootDirectories'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccessPointRootDirectory.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
