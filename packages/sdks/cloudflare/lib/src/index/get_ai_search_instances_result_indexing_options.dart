// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstancesResultIndexingOptions({
  /// Generates a per-file summary, topics, and keywords during indexing for text files and media transcripts of at least three chunks. The summary and keywords are stored as the item's context metadata (a context you set is kept), and the topics are added to chunk context headers where they fit. Best effort: a file whose summary fails is indexed without one. The model calls are billed to your account through the instance's AI Gateway. Changing this triggers a full re-index. Defaults to false.
  required final pulumi.Input<bool> fileSummary,

  /// Available values: "porter", "trigram".
  required final pulumi.Input<String> keywordTokenizer,
  required final pulumi.Input<bool> useOcr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSummary': fileSummary,
      'keywordTokenizer': keywordTokenizer,
      'useOcr': useOcr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSummary: pulumi.decodeInput(map['fileSummary'], pulumi.decodeBool),
      keywordTokenizer: pulumi.decodeInput(
        map['keywordTokenizer'],
        pulumi.decodeString,
      ),
      useOcr: pulumi.decodeInput(map['useOcr'], pulumi.decodeBool),
    );
  }
}
