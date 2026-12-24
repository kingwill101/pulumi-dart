// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSource.
class const GetSourceMigrationcenterV1alpha1Result({
  /// The timestamp when the source was created.
  final String? createTime,

  /// Free-text description.
  final String? description,

  /// User-friendly display name.
  final String? displayName,

  /// The number of frames that were reported by the source and contained errors.
  final int? errorFrameCount,

  /// If `true`, the source is managed by other service(s).
  final bool? isManaged,

  /// The full name of the source.
  final String? name,

  /// Number of frames that are still being processed.
  final int? pendingFrameCount,

  /// The information confidence of the source. The higher the value, the higher the confidence.
  final int? priority,

  /// The state of the source.
  final String? state,

  /// Data source type.
  final String? type,

  /// The timestamp when the source was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'errorFrameCount': ?errorFrameCount,
      'isManaged': ?isManaged,
      'name': ?name,
      'pendingFrameCount': ?pendingFrameCount,
      'priority': ?priority,
      'state': ?state,
      'type': ?type,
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
      errorFrameCount: pulumi.decodeOptional(
        map['errorFrameCount'],
        pulumi.decodeInt,
      ),
      isManaged: pulumi.decodeOptional(map['isManaged'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pendingFrameCount: pulumi.decodeOptional(
        map['pendingFrameCount'],
        pulumi.decodeInt,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
