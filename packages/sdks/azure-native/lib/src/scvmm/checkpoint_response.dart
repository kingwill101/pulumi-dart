// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the resource properties.
class const CheckpointResponse({
  /// Gets ID of the checkpoint.
  final pulumi.Input<String?>? checkpointID,

  /// Gets description of the checkpoint.
  final pulumi.Input<String?>? description,

  /// Gets name of the checkpoint.
  final pulumi.Input<String?>? name,

  /// Gets ID of parent of the checkpoint.
  final pulumi.Input<String?>? parentCheckpointID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkpointID': ?checkpointID,
      'description': ?description,
      'name': ?name,
      'parentCheckpointID': ?parentCheckpointID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkpointID: pulumi.decodeOptionalInput(
        map['checkpointID'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentCheckpointID: pulumi.decodeOptionalInput(
        map['parentCheckpointID'],
        pulumi.decodeString,
      ),
    );
  }
}
