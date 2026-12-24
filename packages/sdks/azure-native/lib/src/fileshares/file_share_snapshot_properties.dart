// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// FileShareSnapshot properties
class const FileShareSnapshotProperties({
  /// The initiator of the FileShareSnapshot. This is a user-defined value.
  final pulumi.Input<String?>? initiatorId,

  /// The metadata
  final pulumi.Input<Map<String, String>?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initiatorId': ?initiatorId,
      'metadata': ?metadata,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initiatorId: pulumi.decodeOptionalInput(
        map['initiatorId'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
