// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_basic_card_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_browse_carousel_card_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_card_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_carousel_select_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_image_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_link_out_suggestion_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_list_select_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_media_content_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_quick_replies_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_carousel_card_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_standalone_card_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_text_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_simple_responses_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_suggestions_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_table_card_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_telephony_play_audio_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_telephony_synthesize_speech_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_telephony_transfer_call_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_text_response.dart';

/// Corresponds to the `Response` field in the Dialogflow console.
class const GoogleCloudDialogflowV2beta1IntentMessageResponse({
  /// Displays a basic card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageBasicCardResponse
  >
  basicCard,

  /// Browse carousel card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardResponse
  >
  browseCarouselCard,

  /// Displays a card.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageCardResponse
  >
  card,

  /// Displays a carousel card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageCarouselSelectResponse
  >
  carouselSelect,

  /// Displays an image.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageImageResponse
  >
  image,

  /// Displays a link out suggestion chip for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageLinkOutSuggestionResponse
  >
  linkOutSuggestion,

  /// Displays a list card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageListSelectResponse
  >
  listSelect,

  /// The media content card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponse
  >
  mediaContent,

  /// A custom platform-specific response.
  required final pulumi.Input<Map<String, String>> payload,

  /// Optional. The platform that this message is intended for.
  required final pulumi.Input<String> platform,

  /// Displays quick replies.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageQuickRepliesResponse
  >
  quickReplies,

  /// Rich Business Messaging (RBM) carousel rich card response.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardResponse
  >
  rbmCarouselRichCard,

  /// Standalone Rich Business Messaging (RBM) rich card response.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardResponse
  >
  rbmStandaloneRichCard,

  /// Rich Business Messaging (RBM) text response. RBM allows businesses to send enriched and branded versions of SMS. See https://jibe.google.com/business-messaging.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmTextResponse
  >
  rbmText,

  /// Returns a voice or text-only response for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageSimpleResponsesResponse
  >
  simpleResponses,

  /// Displays suggestion chips for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageSuggestionsResponse
  >
  suggestions,

  /// Table card for Actions on Google.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageTableCardResponse
  >
  tableCard,

  /// Plays audio from a file in Telephony Gateway.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageTelephonyPlayAudioResponse
  >
  telephonyPlayAudio,

  /// Synthesizes speech in Telephony Gateway.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageTelephonySynthesizeSpeechResponse
  >
  telephonySynthesizeSpeech,

  /// Transfers the call in Telephony Gateway.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageTelephonyTransferCallResponse
  >
  telephonyTransferCall,

  /// Returns a text response.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageTextResponse
  >
  text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicCard':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageBasicCardResponse,
            Map<String, dynamic>
          >(basicCard, (value) => value.toMap()),
      'browseCarouselCard':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardResponse,
            Map<String, dynamic>
          >(browseCarouselCard, (value) => value.toMap()),
      'card':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageCardResponse,
            Map<String, dynamic>
          >(card, (value) => value.toMap()),
      'carouselSelect':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageCarouselSelectResponse,
            Map<String, dynamic>
          >(carouselSelect, (value) => value.toMap()),
      'image':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImageResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'linkOutSuggestion':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageLinkOutSuggestionResponse,
            Map<String, dynamic>
          >(linkOutSuggestion, (value) => value.toMap()),
      'listSelect':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageListSelectResponse,
            Map<String, dynamic>
          >(listSelect, (value) => value.toMap()),
      'mediaContent':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponse,
            Map<String, dynamic>
          >(mediaContent, (value) => value.toMap()),
      'payload': payload,
      'platform': platform,
      'quickReplies':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageQuickRepliesResponse,
            Map<String, dynamic>
          >(quickReplies, (value) => value.toMap()),
      'rbmCarouselRichCard':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardResponse,
            Map<String, dynamic>
          >(rbmCarouselRichCard, (value) => value.toMap()),
      'rbmStandaloneRichCard':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardResponse,
            Map<String, dynamic>
          >(rbmStandaloneRichCard, (value) => value.toMap()),
      'rbmText':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmTextResponse,
            Map<String, dynamic>
          >(rbmText, (value) => value.toMap()),
      'simpleResponses':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageSimpleResponsesResponse,
            Map<String, dynamic>
          >(simpleResponses, (value) => value.toMap()),
      'suggestions':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageSuggestionsResponse,
            Map<String, dynamic>
          >(suggestions, (value) => value.toMap()),
      'tableCard':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTableCardResponse,
            Map<String, dynamic>
          >(tableCard, (value) => value.toMap()),
      'telephonyPlayAudio':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTelephonyPlayAudioResponse,
            Map<String, dynamic>
          >(telephonyPlayAudio, (value) => value.toMap()),
      'telephonySynthesizeSpeech':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTelephonySynthesizeSpeechResponse,
            Map<String, dynamic>
          >(telephonySynthesizeSpeech, (value) => value.toMap()),
      'telephonyTransferCall':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTelephonyTransferCallResponse,
            Map<String, dynamic>
          >(telephonyTransferCall, (value) => value.toMap()),
      'text':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageTextResponse,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicCard: pulumi.decodeObjectInput(
        map['basicCard'],
        GoogleCloudDialogflowV2beta1IntentMessageBasicCardResponse.fromMap,
      ),
      browseCarouselCard: pulumi.decodeObjectInput(
        map['browseCarouselCard'],
        GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardResponse
            .fromMap,
      ),
      card: pulumi.decodeObjectInput(
        map['card'],
        GoogleCloudDialogflowV2beta1IntentMessageCardResponse.fromMap,
      ),
      carouselSelect: pulumi.decodeObjectInput(
        map['carouselSelect'],
        GoogleCloudDialogflowV2beta1IntentMessageCarouselSelectResponse.fromMap,
      ),
      image: pulumi.decodeObjectInput(
        map['image'],
        GoogleCloudDialogflowV2beta1IntentMessageImageResponse.fromMap,
      ),
      linkOutSuggestion: pulumi.decodeObjectInput(
        map['linkOutSuggestion'],
        GoogleCloudDialogflowV2beta1IntentMessageLinkOutSuggestionResponse
            .fromMap,
      ),
      listSelect: pulumi.decodeObjectInput(
        map['listSelect'],
        GoogleCloudDialogflowV2beta1IntentMessageListSelectResponse.fromMap,
      ),
      mediaContent: pulumi.decodeObjectInput(
        map['mediaContent'],
        GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponse.fromMap,
      ),
      payload: pulumi.decodeInput(
        map['payload'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      platform: pulumi.decodeInput(map['platform'], pulumi.decodeString),
      quickReplies: pulumi.decodeObjectInput(
        map['quickReplies'],
        GoogleCloudDialogflowV2beta1IntentMessageQuickRepliesResponse.fromMap,
      ),
      rbmCarouselRichCard: pulumi.decodeObjectInput(
        map['rbmCarouselRichCard'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardResponse
            .fromMap,
      ),
      rbmStandaloneRichCard: pulumi.decodeObjectInput(
        map['rbmStandaloneRichCard'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardResponse
            .fromMap,
      ),
      rbmText: pulumi.decodeObjectInput(
        map['rbmText'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmTextResponse.fromMap,
      ),
      simpleResponses: pulumi.decodeObjectInput(
        map['simpleResponses'],
        GoogleCloudDialogflowV2beta1IntentMessageSimpleResponsesResponse
            .fromMap,
      ),
      suggestions: pulumi.decodeObjectInput(
        map['suggestions'],
        GoogleCloudDialogflowV2beta1IntentMessageSuggestionsResponse.fromMap,
      ),
      tableCard: pulumi.decodeObjectInput(
        map['tableCard'],
        GoogleCloudDialogflowV2beta1IntentMessageTableCardResponse.fromMap,
      ),
      telephonyPlayAudio: pulumi.decodeObjectInput(
        map['telephonyPlayAudio'],
        GoogleCloudDialogflowV2beta1IntentMessageTelephonyPlayAudioResponse
            .fromMap,
      ),
      telephonySynthesizeSpeech: pulumi.decodeObjectInput(
        map['telephonySynthesizeSpeech'],
        GoogleCloudDialogflowV2beta1IntentMessageTelephonySynthesizeSpeechResponse
            .fromMap,
      ),
      telephonyTransferCall: pulumi.decodeObjectInput(
        map['telephonyTransferCall'],
        GoogleCloudDialogflowV2beta1IntentMessageTelephonyTransferCallResponse
            .fromMap,
      ),
      text: pulumi.decodeObjectInput(
        map['text'],
        GoogleCloudDialogflowV2beta1IntentMessageTextResponse.fromMap,
      ),
    );
  }
}
