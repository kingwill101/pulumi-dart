// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_confirmation_setting_failure_response_message_group_variation_custom_payload.dart';
import 'v2models_intent_confirmation_setting_failure_response_message_group_variation_image_response_card.dart';
import 'v2models_intent_confirmation_setting_failure_response_message_group_variation_plain_text_message.dart';
import 'v2models_intent_confirmation_setting_failure_response_message_group_variation_ssml_message.dart';

class const V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariation({
  /// Configuration block for a message in a custom format defined by the client application. See `customPayload`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationCustomPayload?
  >?
  customPayload,

  /// Configuration block for a message that defines a response card that the client application can show to the user. See `imageResponseCard`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationImageResponseCard?
  >?
  imageResponseCard,

  /// Configuration block for a message in plain text format. See `plainTextMessage`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationPlainTextMessage?
  >?
  plainTextMessage,

  /// Configuration block for a message in Speech Synthesis Markup Language (SSML). See `ssmlMessage`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationSsmlMessage?
  >?
  ssmlMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPayload':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationCustomPayload,
            Map<String, dynamic>
          >(customPayload, (value) => value.toMap()),
      'imageResponseCard':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationImageResponseCard,
            Map<String, dynamic>
          >(imageResponseCard, (value) => value.toMap()),
      'plainTextMessage':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationPlainTextMessage,
            Map<String, dynamic>
          >(plainTextMessage, (value) => value.toMap()),
      'ssmlMessage':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationSsmlMessage,
            Map<String, dynamic>
          >(ssmlMessage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPayload: pulumi.decodeOptionalObjectInput(
        map['customPayload'],
        V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationCustomPayload
            .fromMap,
      ),
      imageResponseCard: pulumi.decodeOptionalObjectInput(
        map['imageResponseCard'],
        V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationImageResponseCard
            .fromMap,
      ),
      plainTextMessage: pulumi.decodeOptionalObjectInput(
        map['plainTextMessage'],
        V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationPlainTextMessage
            .fromMap,
      ),
      ssmlMessage: pulumi.decodeOptionalObjectInput(
        map['ssmlMessage'],
        V2modelsIntentConfirmationSettingFailureResponseMessageGroupVariationSsmlMessage
            .fromMap,
      ),
    );
  }
}
