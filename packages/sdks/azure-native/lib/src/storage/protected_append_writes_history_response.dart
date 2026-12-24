// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Protected append writes history setting for the blob container with Legal holds.
class const ProtectedAppendWritesHistoryResponse({
  /// When enabled, new blocks can be written to both 'Append and Bock Blobs' while maintaining legal hold protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted.
  final pulumi.Input<bool?>? allowProtectedAppendWritesAll,

  /// Returns the date and time the tag was added.
  required final pulumi.Input<String> timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowProtectedAppendWritesAll': ?allowProtectedAppendWritesAll,
      'timestamp': timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowProtectedAppendWritesAll: pulumi.decodeOptionalInput(
        map['allowProtectedAppendWritesAll'],
        pulumi.decodeBool,
      ),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
    );
  }
}
