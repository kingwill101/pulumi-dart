// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_token_detected_break_type.dart';

/// Detected break at the end of a Token.
class const GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreak({
  /// Detected break type.
  final pulumi.Input<
    GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakType?
  >?
  type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakType.fromValue,
      ),
    );
  }
}
