// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_basic_card.dart';
import 'google_cloud_dialogflow_v2_intent_message_browse_carousel_card.dart';
import 'google_cloud_dialogflow_v2_intent_message_card.dart';
import 'google_cloud_dialogflow_v2_intent_message_carousel_select.dart';
import 'google_cloud_dialogflow_v2_intent_message_image.dart';
import 'google_cloud_dialogflow_v2_intent_message_link_out_suggestion.dart';
import 'google_cloud_dialogflow_v2_intent_message_list_select.dart';
import 'google_cloud_dialogflow_v2_intent_message_media_content.dart';
import 'google_cloud_dialogflow_v2_intent_message_platform.dart';
import 'google_cloud_dialogflow_v2_intent_message_quick_replies.dart';
import 'google_cloud_dialogflow_v2_intent_message_simple_responses.dart';
import 'google_cloud_dialogflow_v2_intent_message_suggestions.dart';
import 'google_cloud_dialogflow_v2_intent_message_table_card.dart';
import 'google_cloud_dialogflow_v2_intent_message_text.dart';

/// A rich response message. Corresponds to the intent `Response` field in the Dialogflow console. For more information, see [Rich response messages](https://cloud.google.com/dialogflow/docs/intents-rich-messages).
class const GoogleCloudDialogflowV2IntentMessage({
  /// The basic card response for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageBasicCard?>? basicCard,

  /// Browse carousel card for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageBrowseCarouselCard?>?
  browseCarouselCard,

  /// The card response.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageCard?>? card,

  /// The carousel card response for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageCarouselSelect?>?
  carouselSelect,

  /// The image response.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageImage?>? image,

  /// The link out suggestion chip for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageLinkOutSuggestion?>?
  linkOutSuggestion,

  /// The list card response for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageListSelect?>?
  listSelect,

  /// The media content card for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageMediaContent?>?
  mediaContent,

  /// A custom platform-specific response.
  final pulumi.Input<Map<String, String>?>? payload,

  /// Optional. The platform that this message is intended for.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessagePlatform?>? platform,

  /// The quick replies response.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageQuickReplies?>?
  quickReplies,

  /// The voice and text-only responses for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageSimpleResponses?>?
  simpleResponses,

  /// The suggestion chips for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageSuggestions?>?
  suggestions,

  /// Table card for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageTableCard?>? tableCard,

  /// The text response.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageText?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicCard':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageBasicCard,
            Map<String, dynamic>
          >(basicCard, (value) => value.toMap()),
      'browseCarouselCard':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageBrowseCarouselCard,
            Map<String, dynamic>
          >(browseCarouselCard, (value) => value.toMap()),
      'card':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageCard,
            Map<String, dynamic>
          >(card, (value) => value.toMap()),
      'carouselSelect':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageCarouselSelect,
            Map<String, dynamic>
          >(carouselSelect, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'linkOutSuggestion':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageLinkOutSuggestion,
            Map<String, dynamic>
          >(linkOutSuggestion, (value) => value.toMap()),
      'listSelect':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageListSelect,
            Map<String, dynamic>
          >(listSelect, (value) => value.toMap()),
      'mediaContent':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageMediaContent,
            Map<String, dynamic>
          >(mediaContent, (value) => value.toMap()),
      'payload': ?payload,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessagePlatform,
            String
          >(platform, (value) => value.wireValue),
      'quickReplies':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageQuickReplies,
            Map<String, dynamic>
          >(quickReplies, (value) => value.toMap()),
      'simpleResponses':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageSimpleResponses,
            Map<String, dynamic>
          >(simpleResponses, (value) => value.toMap()),
      'suggestions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageSuggestions,
            Map<String, dynamic>
          >(suggestions, (value) => value.toMap()),
      'tableCard':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageTableCard,
            Map<String, dynamic>
          >(tableCard, (value) => value.toMap()),
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicCard: pulumi.decodeOptionalObjectInput(
        map['basicCard'],
        GoogleCloudDialogflowV2IntentMessageBasicCard.fromMap,
      ),
      browseCarouselCard: pulumi.decodeOptionalObjectInput(
        map['browseCarouselCard'],
        GoogleCloudDialogflowV2IntentMessageBrowseCarouselCard.fromMap,
      ),
      card: pulumi.decodeOptionalObjectInput(
        map['card'],
        GoogleCloudDialogflowV2IntentMessageCard.fromMap,
      ),
      carouselSelect: pulumi.decodeOptionalObjectInput(
        map['carouselSelect'],
        GoogleCloudDialogflowV2IntentMessageCarouselSelect.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GoogleCloudDialogflowV2IntentMessageImage.fromMap,
      ),
      linkOutSuggestion: pulumi.decodeOptionalObjectInput(
        map['linkOutSuggestion'],
        GoogleCloudDialogflowV2IntentMessageLinkOutSuggestion.fromMap,
      ),
      listSelect: pulumi.decodeOptionalObjectInput(
        map['listSelect'],
        GoogleCloudDialogflowV2IntentMessageListSelect.fromMap,
      ),
      mediaContent: pulumi.decodeOptionalObjectInput(
        map['mediaContent'],
        GoogleCloudDialogflowV2IntentMessageMediaContent.fromMap,
      ),
      payload: pulumi.decodeOptionalInput(
        map['payload'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      platform: pulumi.decodeEnumOptionalInput(
        map['platform'],
        GoogleCloudDialogflowV2IntentMessagePlatform.fromValue,
      ),
      quickReplies: pulumi.decodeOptionalObjectInput(
        map['quickReplies'],
        GoogleCloudDialogflowV2IntentMessageQuickReplies.fromMap,
      ),
      simpleResponses: pulumi.decodeOptionalObjectInput(
        map['simpleResponses'],
        GoogleCloudDialogflowV2IntentMessageSimpleResponses.fromMap,
      ),
      suggestions: pulumi.decodeOptionalObjectInput(
        map['suggestions'],
        GoogleCloudDialogflowV2IntentMessageSuggestions.fromMap,
      ),
      tableCard: pulumi.decodeOptionalObjectInput(
        map['tableCard'],
        GoogleCloudDialogflowV2IntentMessageTableCard.fromMap,
      ),
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        GoogleCloudDialogflowV2IntentMessageText.fromMap,
      ),
    );
  }
}
