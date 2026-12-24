// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_media_content_media_type.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_media_content_response_media_object.dart';

/// The media content card for Actions on Google.
class const GoogleCloudDialogflowV2beta1IntentMessageMediaContent({
  /// List of media objects.
  required final pulumi.Input<
    List<
      GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObject
    >
  >
  mediaObjects,

  /// Optional. What type of media is the content (ie "audio").
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageMediaContentMediaType?
  >?
  mediaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mediaObjects':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObject
            >,
            List<Map<String, dynamic>>
          >(
            mediaObjects,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObject,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mediaType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageMediaContentMediaType,
            String
          >(mediaType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mediaObjects: pulumi.decodeInput(
        map['mediaObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObject
              .fromMap,
        ),
      ),
      mediaType: pulumi.decodeEnumOptionalInput(
        map['mediaType'],
        GoogleCloudDialogflowV2beta1IntentMessageMediaContentMediaType
            .fromValue,
      ),
    );
  }
}
