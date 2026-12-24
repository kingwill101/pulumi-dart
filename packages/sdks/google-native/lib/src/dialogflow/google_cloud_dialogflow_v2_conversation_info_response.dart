// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents metadata of a conversation.
class const GoogleCloudDialogflowV2ConversationInfoResponse({
  /// Optional. The language code of the conversation data within this dataset. See https://cloud.google.com/apis/design/standard_fields for more information. Supports all UTF-8 languages.
  required final pulumi.Input<String> languageCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'languageCode': languageCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
    );
  }
}
