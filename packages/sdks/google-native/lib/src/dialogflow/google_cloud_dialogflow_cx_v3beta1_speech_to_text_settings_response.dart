// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings related to speech recognition.
class const GoogleCloudDialogflowCxV3beta1SpeechToTextSettingsResponse({
  /// Whether to use speech adaptation for speech recognition.
  required final pulumi.Input<bool> enableSpeechAdaptation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableSpeechAdaptation': enableSpeechAdaptation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableSpeechAdaptation: pulumi.decodeInput(
        map['enableSpeechAdaptation'],
        pulumi.decodeBool,
      ),
    );
  }
}
