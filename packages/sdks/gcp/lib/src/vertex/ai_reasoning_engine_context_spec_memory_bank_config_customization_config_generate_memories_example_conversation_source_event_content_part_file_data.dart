// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartFileData({
  /// The URI of the file in Google Cloud Storage.
  required final pulumi.Input<String> fileUri,

  /// The IANA standard MIME type of the source data.
  required final pulumi.Input<String> mimeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileUri': fileUri, 'mimeType': mimeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileUri: pulumi.decodeInput(map['fileUri'], pulumi.decodeString),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
    );
  }
}
