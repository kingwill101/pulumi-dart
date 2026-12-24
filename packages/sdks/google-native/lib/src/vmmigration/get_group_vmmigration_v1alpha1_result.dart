// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getGroup.
class const GetGroupVmmigrationV1alpha1Result({
  /// The create time timestamp.
  final String? createTime,

  /// User-provided description of the group.
  final String? description,

  /// Display name is a user defined name for this group which can be updated.
  final String? displayName,

  /// Immutable. The target type of this group.
  final String? migrationTargetType,

  /// The Group name.
  final String? name,

  /// The update time timestamp.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'migrationTargetType': ?migrationTargetType,
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      migrationTargetType: pulumi.decodeOptional(
        map['migrationTargetType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
