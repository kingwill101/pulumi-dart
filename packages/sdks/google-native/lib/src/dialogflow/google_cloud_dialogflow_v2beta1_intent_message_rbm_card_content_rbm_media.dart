// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_rbm_card_content_rbm_media_height.dart';

/// Rich Business Messaging (RBM) Media displayed in Cards The following media-types are currently supported: Image Types * image/jpeg * image/jpg' * image/gif * image/png Video Types * video/h263 * video/m4v * video/mp4 * video/mpeg * video/mpeg4 * video/webm
class const GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentRbmMedia({
  /// Publicly reachable URI of the file. The RBM platform determines the MIME type of the file from the content-type field in the HTTP headers when the platform fetches the file. The content-type field must be present and accurate in the HTTP response from the URL.
  required final pulumi.Input<String> fileUri,

  /// Required for cards with vertical orientation. The height of the media within a rich card with a vertical layout. For a standalone card with horizontal layout, height is not customizable, and this field is ignored.
  final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentRbmMediaHeight?
  >?
  height,

  /// Optional. Publicly reachable URI of the thumbnail.If you don't provide a thumbnail URI, the RBM platform displays a blank placeholder thumbnail until the user's device downloads the file. Depending on the user's setting, the file may not download automatically and may require the user to tap a download button.
  final pulumi.Input<String?>? thumbnailUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileUri': fileUri,
      'height':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentRbmMediaHeight,
            String
          >(height, (value) => value.wireValue),
      'thumbnailUri': ?thumbnailUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileUri: pulumi.decodeInput(map['fileUri'], pulumi.decodeString),
      height: pulumi.decodeEnumOptionalInput(
        map['height'],
        GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentRbmMediaHeight
            .fromValue,
      ),
      thumbnailUri: pulumi.decodeOptionalInput(
        map['thumbnailUri'],
        pulumi.decodeString,
      ),
    );
  }
}
