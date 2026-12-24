// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent Assist Smart Compose suggestion data.
class const GoogleCloudContactcenterinsightsV1SmartComposeSuggestionDataResponse({
  /// The system's confidence score that this suggestion is a good match for this conversation, ranging from 0.0 (completely uncertain) to 1.0 (completely certain).
  required final pulumi.Input<double> confidenceScore,

  /// Map that contains metadata about the Smart Compose suggestion and the document from which it originates.
  required final pulumi.Input<Map<String, String>> metadata,

  /// The name of the answer record. Format: projects/{project}/locations/{location}/answerRecords/{answer_record}
  required final pulumi.Input<String> queryRecord,

  /// The content of the suggestion.
  required final pulumi.Input<String> suggestion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceScore': confidenceScore,
      'metadata': metadata,
      'queryRecord': queryRecord,
      'suggestion': suggestion,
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
      suggestion: pulumi.decodeInput(map['suggestion'], pulumi.decodeString),
    );
  }
}
