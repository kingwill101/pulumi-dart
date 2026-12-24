// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartInlineData({
  /// Raw bytes, which should be base64-encoded.
  required final pulumi.Input<String> data,

  /// The IANA standard MIME type of the source data.
  required final pulumi.Input<String> mimeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': data, 'mimeType': mimeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
    );
  }
}
