// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_basic_card.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_browse_carousel_card.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_card.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_carousel_select.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_image.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_link_out_suggestion.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_list_select.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_media_content.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_platform.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_quick_replies.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_carousel_card.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_standalone_card.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_text.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_simple_responses.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_suggestions.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_table_card.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_telephony_play_audio.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_telephony_synthesize_speech.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_telephony_transfer_call.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_text.dart';

/// Corresponds to the `Response` field in the Dialogflow console.
class const GoogleCloudDialogflowV2beta1IntentMessage({
  /// Displays a basic card for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageBasicCard?>?
  basicCard,

  /// Browse carousel card for Actions on Google.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCard?
  >?
  browseCarouselCard,

  /// Displays a card.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageCard?>? card,

  /// Displays a carousel card for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageCarouselSelect?>?
  carouselSelect,

  /// Displays an image.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageImage?>? image,

  /// Displays a link out suggestion chip for Actions on Google.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageLinkOutSuggestion?
  >?
  linkOutSuggestion,

  /// Displays a list card for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageListSelect?>?
  listSelect,

  /// The media content card for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageMediaContent?>?
  mediaContent,

  /// A custom platform-specific response.
  final pulumi.Input<Map<String, String>?>? payload,

  /// Optional. The platform that this message is intended for.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessagePlatform?>?
  platform,

  /// Displays quick replies.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageQuickReplies?>?
  quickReplies,

  /// Rich Business Messaging (RBM) carousel rich card response.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCard?>?
  rbmCarouselRichCard,

  /// Standalone Rich Business Messaging (RBM) rich card response.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCard?
  >?
  rbmStandaloneRichCard,

  /// Rich Business Messaging (RBM) text response. RBM allows businesses to send enriched and branded versions of SMS. See https://jibe.google.com/business-messaging.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageRbmText?>?
  rbmText,

  /// Returns a voice or text-only response for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageSimpleResponses?>?
  simpleResponses,

  /// Displays suggestion chips for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageSuggestions?>?
  suggestions,

  /// Table card for Actions on Google.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageTableCard?>?
  tableCard,

  /// Plays audio from a file in Telephony Gateway.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageTelephonyPlayAudio?
  >?
  telephonyPlayAudio,

  /// Synthesizes speech in Telephony Gateway.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageTelephonySynthesizeSpeech?
  >?
  telephonySynthesizeSpeech,

  /// Transfers the call in Telephony Gateway.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageTelephonyTransferCall?
  >?
  telephonyTransferCall,

  /// Returns a text response.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageText?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicCard':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageBasicCard,
            Map<String, dynamic>
          >(basicCard, (value) => value.toMap()),
      'browseCarouselCard':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCard,
            Map<String, dynamic>
          >(browseCarouselCard, (value) => value.toMap()),
      'card':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageCard,
            Map<String, dynamic>
          >(card, (value) => value.toMap()),
      'carouselSelect':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageCarouselSelect,
            Map<String, dynamic>
          >(carouselSelect, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'linkOutSuggestion':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageLinkOutSuggestion,
            Map<String, dynamic>
          >(linkOutSuggestion, (value) => value.toMap()),
      'listSelect':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageListSelect,
            Map<String, dynamic>
          >(listSelect, (value) => value.toMap()),
      'mediaContent':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageMediaContent,
            Map<String, dynamic>
          >(mediaContent, (value) => value.toMap()),
      'payload': ?payload,
      'platform':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessagePlatform,
            String
          >(platform, (value) => value.wireValue),
      'quickReplies':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageQuickReplies,
            Map<String, dynamic>
          >(quickReplies, (value) => value.toMap()),
      'rbmCarouselRichCard':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCard,
            Map<String, dynamic>
          >(rbmCarouselRichCard, (value) => value.toMap()),
      'rbmStandaloneRichCard':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCard,
            Map<String, dynamic>
          >(rbmStandaloneRichCard, (value) => value.toMap()),
      'rbmText':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmText,
            Map<String, dynamic>
          >(rbmText, (value) => value.toMap()),
      'simpleResponses':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageSimpleResponses,
            Map<String, dynamic>
          >(simpleResponses, (value) => value.toMap()),
      'suggestions':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageSuggestions,
            Map<String, dynamic>
          >(suggestions, (value) => value.toMap()),
      'tableCard':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTableCard,
            Map<String, dynamic>
          >(tableCard, (value) => value.toMap()),
      'telephonyPlayAudio':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTelephonyPlayAudio,
            Map<String, dynamic>
          >(telephonyPlayAudio, (value) => value.toMap()),
      'telephonySynthesizeSpeech':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTelephonySynthesizeSpeech,
            Map<String, dynamic>
          >(telephonySynthesizeSpeech, (value) => value.toMap()),
      'telephonyTransferCall':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTelephonyTransferCall,
            Map<String, dynamic>
          >(telephonyTransferCall, (value) => value.toMap()),
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicCard: pulumi.decodeOptionalObjectInput(
        map['basicCard'],
        GoogleCloudDialogflowV2beta1IntentMessageBasicCard.fromMap,
      ),
      browseCarouselCard: pulumi.decodeOptionalObjectInput(
        map['browseCarouselCard'],
        GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCard.fromMap,
      ),
      card: pulumi.decodeOptionalObjectInput(
        map['card'],
        GoogleCloudDialogflowV2beta1IntentMessageCard.fromMap,
      ),
      carouselSelect: pulumi.decodeOptionalObjectInput(
        map['carouselSelect'],
        GoogleCloudDialogflowV2beta1IntentMessageCarouselSelect.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GoogleCloudDialogflowV2beta1IntentMessageImage.fromMap,
      ),
      linkOutSuggestion: pulumi.decodeOptionalObjectInput(
        map['linkOutSuggestion'],
        GoogleCloudDialogflowV2beta1IntentMessageLinkOutSuggestion.fromMap,
      ),
      listSelect: pulumi.decodeOptionalObjectInput(
        map['listSelect'],
        GoogleCloudDialogflowV2beta1IntentMessageListSelect.fromMap,
      ),
      mediaContent: pulumi.decodeOptionalObjectInput(
        map['mediaContent'],
        GoogleCloudDialogflowV2beta1IntentMessageMediaContent.fromMap,
      ),
      payload: pulumi.decodeOptionalInput(
        map['payload'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      platform: pulumi.decodeEnumOptionalInput(
        map['platform'],
        GoogleCloudDialogflowV2beta1IntentMessagePlatform.fromValue,
      ),
      quickReplies: pulumi.decodeOptionalObjectInput(
        map['quickReplies'],
        GoogleCloudDialogflowV2beta1IntentMessageQuickReplies.fromMap,
      ),
      rbmCarouselRichCard: pulumi.decodeOptionalObjectInput(
        map['rbmCarouselRichCard'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCard.fromMap,
      ),
      rbmStandaloneRichCard: pulumi.decodeOptionalObjectInput(
        map['rbmStandaloneRichCard'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCard.fromMap,
      ),
      rbmText: pulumi.decodeOptionalObjectInput(
        map['rbmText'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmText.fromMap,
      ),
      simpleResponses: pulumi.decodeOptionalObjectInput(
        map['simpleResponses'],
        GoogleCloudDialogflowV2beta1IntentMessageSimpleResponses.fromMap,
      ),
      suggestions: pulumi.decodeOptionalObjectInput(
        map['suggestions'],
        GoogleCloudDialogflowV2beta1IntentMessageSuggestions.fromMap,
      ),
      tableCard: pulumi.decodeOptionalObjectInput(
        map['tableCard'],
        GoogleCloudDialogflowV2beta1IntentMessageTableCard.fromMap,
      ),
      telephonyPlayAudio: pulumi.decodeOptionalObjectInput(
        map['telephonyPlayAudio'],
        GoogleCloudDialogflowV2beta1IntentMessageTelephonyPlayAudio.fromMap,
      ),
      telephonySynthesizeSpeech: pulumi.decodeOptionalObjectInput(
        map['telephonySynthesizeSpeech'],
        GoogleCloudDialogflowV2beta1IntentMessageTelephonySynthesizeSpeech
            .fromMap,
      ),
      telephonyTransferCall: pulumi.decodeOptionalObjectInput(
        map['telephonyTransferCall'],
        GoogleCloudDialogflowV2beta1IntentMessageTelephonyTransferCall.fromMap,
      ),
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        GoogleCloudDialogflowV2beta1IntentMessageText.fromMap,
      ),
    );
  }
}
