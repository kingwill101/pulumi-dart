import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of the article suggestion model. If not provided, model_type is used.
enum GoogleCloudDialogflowV2ArticleSuggestionModelMetadataTrainingModelType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modelTypeUnspecified("MODEL_TYPE_UNSPECIFIED"),
  smartReplyDualEncoderModel("SMART_REPLY_DUAL_ENCODER_MODEL"),
  smartReplyBertModel("SMART_REPLY_BERT_MODEL");

  static GoogleCloudDialogflowV2ArticleSuggestionModelMetadataTrainingModelType
  fromValue(String value) => switch (value) {
    "MODEL_TYPE_UNSPECIFIED" => .modelTypeUnspecified,
    "SMART_REPLY_DUAL_ENCODER_MODEL" => .smartReplyDualEncoderModel,
    "SMART_REPLY_BERT_MODEL" => .smartReplyBertModel,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2ArticleSuggestionModelMetadataTrainingModelType value: $value',
    ),
  };
}
