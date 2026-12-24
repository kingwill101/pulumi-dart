// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_image_response.dart';

/// Response media object for media content card.
class const GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObjectResponse({
  /// Url where the media is stored.
  required final pulumi.Input<String> contentUrl,

  /// Optional. Description of media card.
  required final pulumi.Input<String> description,

  /// Optional. Icon to display above media content.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageImageResponse
  >
  icon,

  /// Optional. Image to display above media content.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageImageResponse
  >
  largeImage,

  /// Name of media card.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentUrl': contentUrl,
      'description': description,
      'icon':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImageResponse,
            Map<String, dynamic>
          >(icon, (value) => value.toMap()),
      'largeImage':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImageResponse,
            Map<String, dynamic>
          >(largeImage, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentUrl: pulumi.decodeInput(map['contentUrl'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      icon: pulumi.decodeObjectInput(
        map['icon'],
        GoogleCloudDialogflowV2beta1IntentMessageImageResponse.fromMap,
      ),
      largeImage: pulumi.decodeObjectInput(
        map['largeImage'],
        GoogleCloudDialogflowV2beta1IntentMessageImageResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
