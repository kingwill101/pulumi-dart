// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppDefaultChannelProfileWebWidgetConfig({
  /// (Output)
  /// The modality of the web widget.
  /// Possible values:
  /// UNKNOWN_MODALITY
  /// CHAT_AND_VOICE
  /// VOICE_ONLY
  /// CHAT_ONLY
  final pulumi.Input<String?>? modality,

  /// (Output)
  /// The theme of the web widget.
  /// Possible values:
  /// UNKNOWN_THEME
  /// LIGHT
  /// DARK
  final pulumi.Input<String?>? theme,

  /// (Output)
  /// The title of the web widget.
  final pulumi.Input<String?>? webWidgetTitle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modality': ?modality,
      'theme': ?theme,
      'webWidgetTitle': ?webWidgetTitle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modality: pulumi.decodeOptionalInput(
        map['modality'],
        pulumi.decodeString,
      ),
      theme: pulumi.decodeOptionalInput(map['theme'], pulumi.decodeString),
      webWidgetTitle: pulumi.decodeOptionalInput(
        map['webWidgetTitle'],
        pulumi.decodeString,
      ),
    );
  }
}
