// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_article_suggestion_model_metadata_training_model_type.dart';

/// Metadata for article suggestion models.
class const GoogleCloudDialogflowV2ArticleSuggestionModelMetadata({
  /// Optional. Type of the article suggestion model. If not provided, model_type is used.
  final pulumi.Input<
    GoogleCloudDialogflowV2ArticleSuggestionModelMetadataTrainingModelType?
  >?
  trainingModelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trainingModelType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2ArticleSuggestionModelMetadataTrainingModelType,
            String
          >(trainingModelType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trainingModelType: pulumi.decodeEnumOptionalInput(
        map['trainingModelType'],
        GoogleCloudDialogflowV2ArticleSuggestionModelMetadataTrainingModelType
            .fromValue,
      ),
    );
  }
}
