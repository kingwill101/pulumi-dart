// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent Assist Article Suggestion data.
class const GoogleCloudContactcenterinsightsV1ArticleSuggestionDataResponse({
  /// The system's confidence score that this article is a good match for this conversation, ranging from 0.0 (completely uncertain) to 1.0 (completely certain).
  required final pulumi.Input<double> confidenceScore,

  /// Map that contains metadata about the Article Suggestion and the document that it originates from.
  required final pulumi.Input<Map<String, String>> metadata,

  /// The name of the answer record. Format: projects/{project}/locations/{location}/answerRecords/{answer_record}
  required final pulumi.Input<String> queryRecord,

  /// The knowledge document that this answer was extracted from. Format: projects/{project}/knowledgeBases/{knowledge_base}/documents/{document}
  required final pulumi.Input<String> source,

  /// Article title.
  required final pulumi.Input<String> title,

  /// Article URI.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceScore': confidenceScore,
      'metadata': metadata,
      'queryRecord': queryRecord,
      'source': source,
      'title': title,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceScore: pulumi.decodeInput(
        map['confidenceScore'],
        pulumi.decodeNumber,
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queryRecord: pulumi.decodeInput(map['queryRecord'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
