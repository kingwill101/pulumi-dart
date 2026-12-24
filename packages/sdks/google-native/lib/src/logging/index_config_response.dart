// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for an indexed field.
class const IndexConfigResponse({
  /// The timestamp when the index was last modified.This is used to return the timestamp, and will be ignored if supplied during update.
  required final pulumi.Input<String> createTime,

  /// The LogEntry field path to index.Note that some paths are automatically indexed, and other paths are not eligible for indexing. See indexing documentation( https://cloud.google.com/logging/docs/view/advanced-queries#indexed-fields) for details.For example: jsonPayload.request.status
  required final pulumi.Input<String> fieldPath,

  /// The type of data in this index.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'fieldPath': fieldPath,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      fieldPath: pulumi.decodeInput(map['fieldPath'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
