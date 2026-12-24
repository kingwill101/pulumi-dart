import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of how to aggregate answers.
enum GoogleCloudDatalabelingV1beta1ImageClassificationConfigAnswerAggregationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  stringAggregationTypeUnspecified("STRING_AGGREGATION_TYPE_UNSPECIFIED"),
  majorityVote("MAJORITY_VOTE"),
  unanimousVote("UNANIMOUS_VOTE"),
  noAggregation("NO_AGGREGATION");

  static GoogleCloudDatalabelingV1beta1ImageClassificationConfigAnswerAggregationType
  fromValue(String value) => switch (value) {
    "STRING_AGGREGATION_TYPE_UNSPECIFIED" => .stringAggregationTypeUnspecified,
    "MAJORITY_VOTE" => .majorityVote,
    "UNANIMOUS_VOTE" => .unanimousVote,
    "NO_AGGREGATION" => .noAggregation,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatalabelingV1beta1ImageClassificationConfigAnswerAggregationType value: $value',
    ),
  };
}
