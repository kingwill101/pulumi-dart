// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataStoreDocumentProcessingConfigChunkingConfigLayoutBasedChunkingConfig({
  /// The token size limit for each chunk.
  /// Supported values: 100-500 (inclusive). Default value: 500.
  final pulumi.Input<int?>? chunkSize,

  /// Whether to include appending different levels of headings to chunks from the middle of the document to prevent context loss.
  /// Default value: False.
  final pulumi.Input<bool?>? includeAncestorHeadings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chunkSize': ?chunkSize,
      'includeAncestorHeadings': ?includeAncestorHeadings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chunkSize: pulumi.decodeOptionalInput(map['chunkSize'], pulumi.decodeInt),
      includeAncestorHeadings: pulumi.decodeOptionalInput(
        map['includeAncestorHeadings'],
        pulumi.decodeBool,
      ),
    );
  }
}
