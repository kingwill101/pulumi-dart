// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_gateway_settings_settings_antivirus_notification_settings.dart';

class const ZeroTrustGatewaySettingsSettingsAntivirus({
  /// Specify whether to enable anti-virus scanning on downloads.
  final pulumi.Input<bool?>? enabledDownloadPhase,

  /// Specify whether to enable anti-virus scanning on uploads.
  final pulumi.Input<bool?>? enabledUploadPhase,

  /// Specify whether to block requests for unscannable files.
  final pulumi.Input<bool?>? failClosed,

  /// Configure the message the user's device shows during an antivirus scan.
  final pulumi.Input<
    ZeroTrustGatewaySettingsSettingsAntivirusNotificationSettings?
  >?
  notificationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledDownloadPhase': ?enabledDownloadPhase,
      'enabledUploadPhase': ?enabledUploadPhase,
      'failClosed': ?failClosed,
      'notificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustGatewaySettingsSettingsAntivirusNotificationSettings,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledDownloadPhase: pulumi.decodeOptionalInput(
        map['enabledDownloadPhase'],
        pulumi.decodeBool,
      ),
      enabledUploadPhase: pulumi.decodeOptionalInput(
        map['enabledUploadPhase'],
        pulumi.decodeBool,
      ),
      failClosed: pulumi.decodeOptionalInput(
        map['failClosed'],
        pulumi.decodeBool,
      ),
      notificationSettings: pulumi.decodeOptionalObjectInput(
        map['notificationSettings'],
        ZeroTrustGatewaySettingsSettingsAntivirusNotificationSettings.fromMap,
      ),
    );
  }
}
