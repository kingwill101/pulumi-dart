// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A text segment in the Document.text. The indices may be out of bounds which indicate that the text extends into another document shard for large sharded documents. See ShardInfo.text_offset
class const GoogleCloudDocumentaiV1DocumentTextAnchorTextSegment({
  /// TextSegment half open end UTF-8 char index in the Document.text.
  final pulumi.Input<String?>? endIndex,

  /// TextSegment start UTF-8 char index in the Document.text.
  final pulumi.Input<String?>? startIndex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endIndex': ?endIndex, 'startIndex': ?startIndex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIndex: pulumi.decodeOptionalInput(
        map['endIndex'],
        pulumi.decodeString,
      ),
      startIndex: pulumi.decodeOptionalInput(
        map['startIndex'],
        pulumi.decodeString,
      ),
    );
  }
}
