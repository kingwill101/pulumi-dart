// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataStoreDocumentProcessingConfigParsingConfigOverrideOcrParsingConfig({
  /// If true, will use native text instead of OCR text on pages containing native text.
  required final pulumi.Input<bool> useNativeText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'useNativeText': useNativeText};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      useNativeText: pulumi.decodeInput(
        map['useNativeText'],
        pulumi.decodeBool,
      ),
    );
  }
}
