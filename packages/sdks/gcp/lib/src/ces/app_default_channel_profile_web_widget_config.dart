// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_default_channel_profile_web_widget_config_security_settings.dart';

class const AppDefaultChannelProfileWebWidgetConfig({
  /// The modality of the web widget.
  /// Possible values:
  /// UNKNOWN_MODALITY
  /// CHAT_AND_VOICE
  /// VOICE_ONLY
  /// CHAT_ONLY
  final pulumi.Input<String?>? modality,

  /// The security settings of the web widget.
  /// Structure is documented below.
  final pulumi.Input<AppDefaultChannelProfileWebWidgetConfigSecuritySettings?>?
  securitySettings,

  /// The theme of the web widget.
  /// Possible values:
  /// UNKNOWN_THEME
  /// LIGHT
  /// DARK
  final pulumi.Input<String?>? theme,

  /// The title of the web widget.
  final pulumi.Input<String?>? webWidgetTitle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modality': ?modality,
      'securitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            AppDefaultChannelProfileWebWidgetConfigSecuritySettings,
            Map<String, dynamic>
          >(securitySettings, (value) => value.toMap()),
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
      securitySettings: pulumi.decodeOptionalObjectInput(
        map['securitySettings'],
        AppDefaultChannelProfileWebWidgetConfigSecuritySettings.fromMap,
      ),
      theme: pulumi.decodeOptionalInput(map['theme'], pulumi.decodeString),
      webWidgetTitle: pulumi.decodeOptionalInput(
        map['webWidgetTitle'],
        pulumi.decodeString,
      ),
    );
  }
}
