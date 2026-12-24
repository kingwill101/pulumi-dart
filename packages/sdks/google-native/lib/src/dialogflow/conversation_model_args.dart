// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_article_suggestion_model_metadata.dart';
import 'google_cloud_dialogflow_v2_input_dataset.dart';
import 'google_cloud_dialogflow_v2_smart_reply_model_metadata.dart';

/// {@template pulumi_dialogflow_v2_conversation_model_args_doc}
/// The set of arguments for ConversationModel.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v2_conversation_model_args_doc}
class const ConversationModelArgs({
  /// Metadata for article suggestion models.
  final pulumi.Input<GoogleCloudDialogflowV2ArticleSuggestionModelMetadata?>?
  articleSuggestionModelMetadata,

  /// Datasets used to create model.
  required final pulumi.Input<List<GoogleCloudDialogflowV2InputDataset>>
  datasets,

  /// The display name of the model. At most 64 bytes long.
  required final pulumi.Input<String> displayName,

  /// Language code for the conversation model. If not specified, the language is en-US. Language at ConversationModel should be set for all non en-us languages. This should be a [BCP-47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt) language tag. Example: "en-US".
  final pulumi.Input<String?>? languageCode,
  final pulumi.Input<String?>? location,

  /// ConversationModel resource name. Format: `projects//conversationModels/`
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Metadata for smart reply models.
  final pulumi.Input<GoogleCloudDialogflowV2SmartReplyModelMetadata?>?
  smartReplyModelMetadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'articleSuggestionModelMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2ArticleSuggestionModelMetadata,
            Map<String, dynamic>
          >(articleSuggestionModelMetadata, (value) => value.toMap()),
      'datasets':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2InputDataset>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2InputDataset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'displayName': displayName,
      'languageCode': ?languageCode,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'smartReplyModelMetadata':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2SmartReplyModelMetadata,
            Map<String, dynamic>
          >(smartReplyModelMetadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      articleSuggestionModelMetadata: pulumi.decodeOptionalObjectInput(
        map['articleSuggestionModelMetadata'],
        GoogleCloudDialogflowV2ArticleSuggestionModelMetadata.fromMap,
      ),
      datasets: pulumi.decodeInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2InputDataset.fromMap,
        ),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      smartReplyModelMetadata: pulumi.decodeOptionalObjectInput(
        map['smartReplyModelMetadata'],
        GoogleCloudDialogflowV2SmartReplyModelMetadata.fromMap,
      ),
    );
  }
}
