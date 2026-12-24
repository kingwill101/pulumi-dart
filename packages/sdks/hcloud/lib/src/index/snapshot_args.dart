// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_snapshot_snapshot_args_doc}
/// The set of arguments for Snapshot.
/// {@endtemplate}
/// {@macro pulumi_index_snapshot_snapshot_args_doc}
class const SnapshotArgs({
  /// Description of the snapshot.
  final pulumi.Input<String?>? description,

  /// User-defined labels (key-value pairs) should be created with.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Server to the snapshot should be created from.
  required final pulumi.Input<int> serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'labels': ?labels,
      'serverId': serverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeInt),
    );
  }
}
