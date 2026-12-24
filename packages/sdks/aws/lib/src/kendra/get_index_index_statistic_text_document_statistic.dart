// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIndexIndexStatisticTextDocumentStatistic({
  /// Total size, in bytes, of the indexed documents.
  required final pulumi.Input<int> indexedTextBytes,

  /// Number of text documents indexed.
  required final pulumi.Input<int> indexedTextDocumentsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexedTextBytes': indexedTextBytes,
      'indexedTextDocumentsCount': indexedTextDocumentsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexedTextBytes: pulumi.decodeInput(
        map['indexedTextBytes'],
        pulumi.decodeInt,
      ),
      indexedTextDocumentsCount: pulumi.decodeInput(
        map['indexedTextDocumentsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
