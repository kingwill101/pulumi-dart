// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCapacityPoolSubvolumeMetadata.
class const GetCapacityPoolSubvolumeMetadataResult({
  /// Most recent access time and date
  final String? accessedTimeStamp,

  /// Bytes used
  final double? bytesUsed,

  /// Most recent change time and date
  final String? changedTimeStamp,

  /// Creation time and date
  final String? creationTimeStamp,

  /// Resource Id
  final String? id,

  /// Most recent modification time and date
  final String? modifiedTimeStamp,

  /// Resource name
  final String? name,

  /// Path to the parent subvolume
  final String? parentPath,

  /// Path to the subvolume
  final String? path,

  /// Permissions of the subvolume
  final String? permissions,

  /// Azure lifecycle management
  final String? provisioningState,

  /// Size of subvolume
  final double? size,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessedTimeStamp': ?accessedTimeStamp,
      'bytesUsed': ?bytesUsed,
      'changedTimeStamp': ?changedTimeStamp,
      'creationTimeStamp': ?creationTimeStamp,
      'id': ?id,
      'modifiedTimeStamp': ?modifiedTimeStamp,
      'name': ?name,
      'parentPath': ?parentPath,
      'path': ?path,
      'permissions': ?permissions,
      'provisioningState': ?provisioningState,
      'size': ?size,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessedTimeStamp: pulumi.decodeOptional(
        map['accessedTimeStamp'],
        pulumi.decodeString,
      ),
      bytesUsed: pulumi.decodeOptional(map['bytesUsed'], pulumi.decodeNumber),
      changedTimeStamp: pulumi.decodeOptional(
        map['changedTimeStamp'],
        pulumi.decodeString,
      ),
      creationTimeStamp: pulumi.decodeOptional(
        map['creationTimeStamp'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedTimeStamp: pulumi.decodeOptional(
        map['modifiedTimeStamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentPath: pulumi.decodeOptional(map['parentPath'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeNumber),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
