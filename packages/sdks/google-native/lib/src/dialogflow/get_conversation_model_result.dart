// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_article_suggestion_model_metadata_response.dart';
import 'google_cloud_dialogflow_v2_input_dataset_response.dart';
import 'google_cloud_dialogflow_v2_smart_reply_model_metadata_response.dart';

/// Result data returned by getConversationModel.
class const GetConversationModelResult({
  /// Metadata for article suggestion models.
  final GoogleCloudDialogflowV2ArticleSuggestionModelMetadataResponse?
  articleSuggestionModelMetadata,

  /// Creation time of this model.
  final String? createTime,

  /// Datasets used to create model.
  final List<GoogleCloudDialogflowV2InputDatasetResponse>? datasets,

  /// The display name of the model. At most 64 bytes long.
  final String? displayName,

  /// Language code for the conversation model. If not specified, the language is en-US. Language at ConversationModel should be set for all non en-us languages. This should be a [BCP-47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt) language tag. Example: "en-US".
  final String? languageCode,

  /// ConversationModel resource name. Format: `projects//conversationModels/`
  final String? name,

  /// Metadata for smart reply models.
  final GoogleCloudDialogflowV2SmartReplyModelMetadataResponse?
  smartReplyModelMetadata,

  /// State of the model. A model can only serve prediction requests after it gets deployed.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'articleSuggestionModelMetadata': ?articleSuggestionModelMetadata
          ?.toMap(),
      'createTime': ?createTime,
      'datasets': ?switch (datasets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudDialogflowV2InputDatasetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'displayName': ?displayName,
      'languageCode': ?languageCode,
      'name': ?name,
      'smartReplyModelMetadata': ?smartReplyModelMetadata?.toMap(),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      articleSuggestionModelMetadata: pulumi.decodeNullableObject(
        map['articleSuggestionModelMetadata'],
        GoogleCloudDialogflowV2ArticleSuggestionModelMetadataResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      datasets: pulumi.decodeOptional(
        map['datasets'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2InputDatasetResponse.fromMap,
        ),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      languageCode: pulumi.decodeOptional(
        map['languageCode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      smartReplyModelMetadata: pulumi.decodeNullableObject(
        map['smartReplyModelMetadata'],
        GoogleCloudDialogflowV2SmartReplyModelMetadataResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
