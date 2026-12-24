// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotTypeValueSelectionSettingAdvancedRecognitionSetting({
  /// Enables using the slot values as a custom vocabulary for recognizing user utterances.
  /// Valid value is `UseSlotValuesAsCustomVocabulary`.
  final pulumi.Input<String?>? audioRecognitionStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioRecognitionStrategy': ?audioRecognitionStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioRecognitionStrategy: pulumi.decodeOptionalInput(
        map['audioRecognitionStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
