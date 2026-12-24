// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_image.dart';

/// Response media object for media content card.
class const GoogleCloudDialogflowV2beta1IntentMessageMediaContentResponseMediaObject({
  /// Url where the media is stored.
  required final pulumi.Input<String> contentUrl,

  /// Optional. Description of media card.
  final pulumi.Input<String?>? description,

  /// Optional. Icon to display above media content.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageImage?>? icon,

  /// Optional. Image to display above media content.
  final pulumi.Input<GoogleCloudDialogflowV2beta1IntentMessageImage?>?
  largeImage,

  /// Name of media card.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentUrl': contentUrl,
      'description': ?description,
      'icon':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImage,
            Map<String, dynamic>
          >(icon, (value) => value.toMap()),
      'largeImage':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImage,
            Map<String, dynamic>
          >(largeImage, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentUrl: pulumi.decodeInput(map['contentUrl'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptionalObjectInput(
        map['icon'],
        GoogleCloudDialogflowV2beta1IntentMessageImage.fromMap,
      ),
      largeImage: pulumi.decodeOptionalObjectInput(
        map['largeImage'],
        GoogleCloudDialogflowV2beta1IntentMessageImage.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
