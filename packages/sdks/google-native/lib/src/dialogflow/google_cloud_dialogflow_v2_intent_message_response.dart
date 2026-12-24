// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_basic_card_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_browse_carousel_card_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_card_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_carousel_select_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_image_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_link_out_suggestion_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_list_select_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_media_content_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_quick_replies_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_simple_responses_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_suggestions_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_table_card_response.dart';
import 'google_cloud_dialogflow_v2_intent_message_text_response.dart';

/// A rich response message. Corresponds to the intent `Response` field in the Dialogflow console. For more information, see [Rich response messages](https://cloud.google.com/dialogflow/docs/intents-rich-messages).
class const GoogleCloudDialogflowV2IntentMessageResponse({
  /// The basic card response for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageBasicCardResponse
  >
  basicCard,

  /// Browse carousel card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageBrowseCarouselCardResponse
  >
  browseCarouselCard,

  /// The card response.
  required final pulumi.Input<GoogleCloudDialogflowV2IntentMessageCardResponse>
  card,

  /// The carousel card response for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageCarouselSelectResponse
  >
  carouselSelect,

  /// The image response.
  required final pulumi.Input<GoogleCloudDialogflowV2IntentMessageImageResponse>
  image,

  /// The link out suggestion chip for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageLinkOutSuggestionResponse
  >
  linkOutSuggestion,

  /// The list card response for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageListSelectResponse
  >
  listSelect,

  /// The media content card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageMediaContentResponse
  >
  mediaContent,

  /// A custom platform-specific response.
  required final pulumi.Input<Map<String, String>> payload,

  /// Optional. The platform that this message is intended for.
  required final pulumi.Input<String> platform,

  /// The quick replies response.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageQuickRepliesResponse
  >
  quickReplies,

  /// The voice and text-only responses for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageSimpleResponsesResponse
  >
  simpleResponses,

  /// The suggestion chips for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageSuggestionsResponse
  >
  suggestions,

  /// Table card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageTableCardResponse
  >
  tableCard,

  /// The text response.
  required final pulumi.Input<GoogleCloudDialogflowV2IntentMessageTextResponse>
  text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicCard':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageBasicCardResponse,
            Map<String, dynamic>
          >(basicCard, (value) => value.toMap()),
      'browseCarouselCard':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageBrowseCarouselCardResponse,
            Map<String, dynamic>
          >(browseCarouselCard, (value) => value.toMap()),
      'card':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageCardResponse,
            Map<String, dynamic>
          >(card, (value) => value.toMap()),
      'carouselSelect':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageCarouselSelectResponse,
            Map<String, dynamic>
          >(carouselSelect, (value) => value.toMap()),
      'image':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageImageResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'linkOutSuggestion':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageLinkOutSuggestionResponse,
            Map<String, dynamic>
          >(linkOutSuggestion, (value) => value.toMap()),
      'listSelect':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageListSelectResponse,
            Map<String, dynamic>
          >(listSelect, (value) => value.toMap()),
      'mediaContent':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageMediaContentResponse,
            Map<String, dynamic>
          >(mediaContent, (value) => value.toMap()),
      'payload': payload,
      'platform': platform,
      'quickReplies':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageQuickRepliesResponse,
            Map<String, dynamic>
          >(quickReplies, (value) => value.toMap()),
      'simpleResponses':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageSimpleResponsesResponse,
            Map<String, dynamic>
          >(simpleResponses, (value) => value.toMap()),
      'suggestions':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageSuggestionsResponse,
            Map<String, dynamic>
          >(suggestions, (value) => value.toMap()),
      'tableCard':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageTableCardResponse,
            Map<String, dynamic>
          >(tableCard, (value) => value.toMap()),
      'text':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2IntentMessageTextResponse,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicCard: pulumi.decodeObjectInput(
        map['basicCard'],
        GoogleCloudDialogflowV2IntentMessageBasicCardResponse.fromMap,
      ),
      browseCarouselCard: pulumi.decodeObjectInput(
        map['browseCarouselCard'],
        GoogleCloudDialogflowV2IntentMessageBrowseCarouselCardResponse.fromMap,
      ),
      card: pulumi.decodeObjectInput(
        map['card'],
        GoogleCloudDialogflowV2IntentMessageCardResponse.fromMap,
      ),
      carouselSelect: pulumi.decodeObjectInput(
        map['carouselSelect'],
        GoogleCloudDialogflowV2IntentMessageCarouselSelectResponse.fromMap,
      ),
      image: pulumi.decodeObjectInput(
        map['image'],
        GoogleCloudDialogflowV2IntentMessageImageResponse.fromMap,
      ),
      linkOutSuggestion: pulumi.decodeObjectInput(
        map['linkOutSuggestion'],
        GoogleCloudDialogflowV2IntentMessageLinkOutSuggestionResponse.fromMap,
      ),
      listSelect: pulumi.decodeObjectInput(
        map['listSelect'],
        GoogleCloudDialogflowV2IntentMessageListSelectResponse.fromMap,
      ),
      mediaContent: pulumi.decodeObjectInput(
        map['mediaContent'],
        GoogleCloudDialogflowV2IntentMessageMediaContentResponse.fromMap,
      ),
      payload: pulumi.decodeInput(
        map['payload'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      platform: pulumi.decodeInput(map['platform'], pulumi.decodeString),
      quickReplies: pulumi.decodeObjectInput(
        map['quickReplies'],
        GoogleCloudDialogflowV2IntentMessageQuickRepliesResponse.fromMap,
      ),
      simpleResponses: pulumi.decodeObjectInput(
        map['simpleResponses'],
        GoogleCloudDialogflowV2IntentMessageSimpleResponsesResponse.fromMap,
      ),
      suggestions: pulumi.decodeObjectInput(
        map['suggestions'],
        GoogleCloudDialogflowV2IntentMessageSuggestionsResponse.fromMap,
      ),
      tableCard: pulumi.decodeObjectInput(
        map['tableCard'],
        GoogleCloudDialogflowV2IntentMessageTableCardResponse.fromMap,
      ),
      text: pulumi.decodeObjectInput(
        map['text'],
        GoogleCloudDialogflowV2IntentMessageTextResponse.fromMap,
      ),
    );
  }
}
