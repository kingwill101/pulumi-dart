// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NfsSnapshot resources.
class const NfsSnapshotState({
  /// The date and time when the snapshot was created.
  final pulumi.Input<String?>? createdAt,

  /// A name for the NFS snapshot. Must be lowercase and composed only of numbers, letters, and "-", up to a limit of 64 characters.
  final pulumi.Input<String?>? name,

  /// The region where the NFS snapshot will be created.
  final pulumi.Input<String?>? region,

  /// The ID of the NFS share to snapshot.
  final pulumi.Input<String?>? shareId,

  /// The size of the snapshot in GiB.
  final pulumi.Input<int?>? size,
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'name': ?name,
      'region': ?region,
      'shareId': ?shareId,
      'size': ?size,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shareId: pulumi.decodeOptionalInput(map['shareId'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
