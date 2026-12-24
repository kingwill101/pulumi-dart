// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'creation_data.dart';

/// Properties under the snapshot resource
class const SnapshotProperties({
  /// Data used when creating a snapshot
  final pulumi.Input<CreationData?>? creationData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationData':
          ?pulumi.Input.mapOptionalInputValue<
            CreationData,
            Map<String, dynamic>
          >(creationData, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationData: pulumi.decodeOptionalObjectInput(
        map['creationData'],
        CreationData.fromMap,
      ),
    );
  }
}
