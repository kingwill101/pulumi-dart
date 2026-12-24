// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AS2 agreement envelope settings.
class const AS2EnvelopeSettingsResponse({
  /// The value indicating whether to auto generate file name.
  required final pulumi.Input<bool> autogenerateFileName,

  /// The template for file name.
  required final pulumi.Input<String> fileNameTemplate,

  /// The message content type.
  required final pulumi.Input<String> messageContentType,

  /// The value indicating whether to suspend message on file name generation error.
  required final pulumi.Input<bool> suspendMessageOnFileNameGenerationError,

  /// The value indicating whether to transmit file name in mime header.
  required final pulumi.Input<bool> transmitFileNameInMimeHeader,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autogenerateFileName': autogenerateFileName,
      'fileNameTemplate': fileNameTemplate,
      'messageContentType': messageContentType,
      'suspendMessageOnFileNameGenerationError':
          suspendMessageOnFileNameGenerationError,
      'transmitFileNameInMimeHeader': transmitFileNameInMimeHeader,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autogenerateFileName: pulumi.decodeInput(
        map['autogenerateFileName'],
        pulumi.decodeBool,
      ),
      fileNameTemplate: pulumi.decodeInput(
        map['fileNameTemplate'],
        pulumi.decodeString,
      ),
      messageContentType: pulumi.decodeInput(
        map['messageContentType'],
        pulumi.decodeString,
      ),
      suspendMessageOnFileNameGenerationError: pulumi.decodeInput(
        map['suspendMessageOnFileNameGenerationError'],
        pulumi.decodeBool,
      ),
      transmitFileNameInMimeHeader: pulumi.decodeInput(
        map['transmitFileNameInMimeHeader'],
        pulumi.decodeBool,
      ),
    );
  }
}
