// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_media_content_response_media_object_response.dart';

/// The media content card for Actions on Google.
class const GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponse({
  /// List of media objects.
  required final pulumi.Input<
    List<
      GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObjectResponse
    >
  >
  mediaObjects,

  /// Optional. What type of media is the content (ie "audio").
  required final pulumi.Input<String> mediaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mediaObjects':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObjectResponse
            >,
            List<Map<String, dynamic>>
          >(
            mediaObjects,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObjectResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mediaType': mediaType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mediaObjects: pulumi.decodeInput(
        map['mediaObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObjectResponse
              .fromMap,
        ),
      ),
      mediaType: pulumi.decodeInput(map['mediaType'], pulumi.decodeString),
    );
  }
}
