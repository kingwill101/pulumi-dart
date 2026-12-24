// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sdkvoice_global_settings_voice_connector.dart';

/// Input properties used for looking up and filtering SdkvoiceGlobalSettings resources.
class const SdkvoiceGlobalSettingsState({
  /// The Voice Connector settings. See voice_connector.
  final pulumi.Input<SdkvoiceGlobalSettingsVoiceConnector?>? voiceConnector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'voiceConnector':
          ?pulumi.Input.mapOptionalInputValue<
            SdkvoiceGlobalSettingsVoiceConnector,
            Map<String, dynamic>
          >(voiceConnector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      voiceConnector: pulumi.decodeOptionalObjectInput(
        map['voiceConnector'],
        SdkvoiceGlobalSettingsVoiceConnector.fromMap,
      ),
    );
  }
}
