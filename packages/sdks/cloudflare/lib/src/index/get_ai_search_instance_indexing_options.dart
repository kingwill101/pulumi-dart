// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetAiSearchInstanceIndexingOptions {
  /// Generates a per-file summary, topics, and keywords during indexing for text files and media transcripts of at least three chunks. The summary and keywords are stored as the item's context metadata (a context you set is kept), and the topics are added to chunk context headers where they fit. Best effort: a file whose summary fails is indexed without one. The model calls are billed to your account through the instance's AI Gateway. Changing this triggers a full re-index. Defaults to false.
  final pulumi.Input<bool> fileSummary;
  /// Tokenizer used for keyword search indexing. porter provides word-level tokenization with Porter stemming (good for natural language queries). trigram enables character-level substring matching (good for partial matches, code, identifiers). Changing this rebuilds the keyword index and triggers a full re-index. Defaults to porter on create; on update, omitting it keeps the current tokenizer.
  /// Available values: "porter", "trigram".
  final pulumi.Input<String> keywordTokenizer;
  /// Enables OCR ingestion for PDFs and images. Changing this triggers a full re-index. Defaults to false.
  final pulumi.Input<bool> useOcr;

  /// Creates a new [GetAiSearchInstanceIndexingOptions].
  /// [fileSummary] Generates a per-file summary, topics, and keywords during indexing for text files and media transcripts of at least three chunks. The summary and keywords are stored as the item's context metadata (a context you set is kept), and the topics are added to chunk context headers where they fit. Best effort: a file whose summary fails is indexed without one. The model calls are billed to your account through the instance's AI Gateway. Changing this triggers a full re-index. Defaults to false.
  /// [keywordTokenizer] Tokenizer used for keyword search indexing. porter provides word-level tokenization with Porter stemming (good for natural language queries). trigram enables character-level substring matching (good for partial matches, code, identifiers). Changing this rebuilds the keyword index and triggers a full re-index. Defaults to porter on create; on update, omitting it keeps the current tokenizer.
  /// [useOcr] Enables OCR ingestion for PDFs and images. Changing this triggers a full re-index. Defaults to false.
  const GetAiSearchInstanceIndexingOptions({
    required this.fileSummary,
    required this.keywordTokenizer,
    required this.useOcr,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSummary': fileSummary,
      'keywordTokenizer': keywordTokenizer,
      'useOcr': useOcr,
    };
  }

  factory GetAiSearchInstanceIndexingOptions.fromMap(Map<String, dynamic> map) {
    return GetAiSearchInstanceIndexingOptions(
      fileSummary: pulumi.Input.fromValue(map['fileSummary'] as bool),
      keywordTokenizer: pulumi.Input.fromValue(map['keywordTokenizer'] as String),
      useOcr: pulumi.Input.fromValue(map['useOcr'] as bool),
    );
  }
}
