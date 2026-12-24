// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  /// The creation time of the snapshot.
  final String? createTime,

  /// The description of the snapshot.
  final String? description,

  /// The name of the snapshot.
  final String? name,

  /// The name of the volume which this snapshot belongs to.
  final String? storageVolume,

  /// The type of the snapshot which indicates whether it was scheduled or manual/ad-hoc.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'name': ?name,
      'storageVolume': ?storageVolume,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      storageVolume: pulumi.decodeOptional(
        map['storageVolume'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
