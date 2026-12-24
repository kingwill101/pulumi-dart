// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexIndexStatisticTextDocumentStatistic({
  /// Total size, in bytes, of the indexed documents.
  final pulumi.Input<int?>? indexedTextBytes,

  /// Number of text documents indexed.
  final pulumi.Input<int?>? indexedTextDocumentsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexedTextBytes': ?indexedTextBytes,
      'indexedTextDocumentsCount': ?indexedTextDocumentsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexedTextBytes: pulumi.decodeOptionalInput(
        map['indexedTextBytes'],
        pulumi.decodeInt,
      ),
      indexedTextDocumentsCount: pulumi.decodeOptionalInput(
        map['indexedTextDocumentsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
