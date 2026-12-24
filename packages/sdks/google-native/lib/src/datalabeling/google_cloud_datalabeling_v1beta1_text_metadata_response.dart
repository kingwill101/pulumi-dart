// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for the text.
class const GoogleCloudDatalabelingV1beta1TextMetadataResponse({
  /// The language of this text, as a [BCP-47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt). Default value is en-US.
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
