// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetAiSearchInstancesResultIndexingOptions {
  /// Generates a per-file summary, topics, and keywords during indexing for text files and media transcripts of at least three chunks. The summary and keywords are stored as the item's context metadata (a context you set is kept), and the topics are added to chunk context headers where they fit. Best effort: a file whose summary fails is indexed without one. The model calls are billed to your account through the instance's AI Gateway. Changing this triggers a full re-index. Defaults to false.
  final pulumi.Input<bool> fileSummary;
  /// Available values: "porter", "trigram".
  final pulumi.Input<String> keywordTokenizer;
  final pulumi.Input<bool> useOcr;

  /// Creates a new [GetAiSearchInstancesResultIndexingOptions].
  /// [fileSummary] Generates a per-file summary, topics, and keywords during indexing for text files and media transcripts of at least three chunks. The summary and keywords are stored as the item's context metadata (a context you set is kept), and the topics are added to chunk context headers where they fit. Best effort: a file whose summary fails is indexed without one. The model calls are billed to your account through the instance's AI Gateway. Changing this triggers a full re-index. Defaults to false.
  /// [keywordTokenizer] Available values: "porter", "trigram".
  /// [useOcr] Required.
  const GetAiSearchInstancesResultIndexingOptions({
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

  factory GetAiSearchInstancesResultIndexingOptions.fromMap(Map<String, dynamic> map) {
    return GetAiSearchInstancesResultIndexingOptions(
      fileSummary: pulumi.Input.fromValue(map['fileSummary'] as bool),
      keywordTokenizer: pulumi.Input.fromValue(map['keywordTokenizer'] as String),
      useOcr: pulumi.Input.fromValue(map['useOcr'] as bool),
    );
  }
}
