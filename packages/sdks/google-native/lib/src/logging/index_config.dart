// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'index_config_type.dart';

/// Configuration for an indexed field.
class const IndexConfig({
  /// The LogEntry field path to index.Note that some paths are automatically indexed, and other paths are not eligible for indexing. See indexing documentation( https://cloud.google.com/logging/docs/view/advanced-queries#indexed-fields) for details.For example: jsonPayload.request.status
  required final pulumi.Input<String> fieldPath,

  /// The type of data in this index.
  required final pulumi.Input<IndexConfigType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fieldPath': fieldPath,
      'type': pulumi.Input.mapInputValue<IndexConfigType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fieldPath: pulumi.decodeInput(map['fieldPath'], pulumi.decodeString),
      type: pulumi.decodeEnumInput(map['type'], IndexConfigType.fromValue),
    );
  }
}
