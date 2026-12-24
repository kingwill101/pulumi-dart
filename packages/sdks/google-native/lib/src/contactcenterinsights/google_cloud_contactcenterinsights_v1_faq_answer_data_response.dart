// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent Assist frequently-asked-question answer data.
class const GoogleCloudContactcenterinsightsV1FaqAnswerDataResponse({
  /// The piece of text from the `source` knowledge base document.
  required final pulumi.Input<String> answer,

  /// The system's confidence score that this answer is a good match for this conversation, ranging from 0.0 (completely uncertain) to 1.0 (completely certain).
  required final pulumi.Input<double> confidenceScore,

  /// Map that contains metadata about the FAQ answer and the document that it originates from.
  required final pulumi.Input<Map<String, String>> metadata,

  /// The name of the answer record. Format: projects/{project}/locations/{location}/answerRecords/{answer_record}
  required final pulumi.Input<String> queryRecord,

  /// The corresponding FAQ question.
  required final pulumi.Input<String> question,

  /// The knowledge document that this answer was extracted from. Format: projects/{project}/knowledgeBases/{knowledge_base}/documents/{document}.
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'answer': answer,
      'confidenceScore': confidenceScore,
      'metadata': metadata,
      'queryRecord': queryRecord,
      'question': question,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      answer: pulumi.decodeInput(map['answer'], pulumi.decodeString),
      confidenceScore: pulumi.decodeInput(
        map['confidenceScore'],
        pulumi.decodeNumber,
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queryRecord: pulumi.decodeInput(map['queryRecord'], pulumi.decodeString),
      question: pulumi.decodeInput(map['question'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
