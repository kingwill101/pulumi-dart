// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_gateway_settings_settings_antivirus_notification_settings.dart';

class const GetZeroTrustGatewaySettingsSettingsAntivirus({
  /// Specify whether to enable anti-virus scanning on downloads.
  required final pulumi.Input<bool> enabledDownloadPhase,

  /// Specify whether to enable anti-virus scanning on uploads.
  required final pulumi.Input<bool> enabledUploadPhase,

  /// Specify whether to block requests for unscannable files.
  required final pulumi.Input<bool> failClosed,

  /// Configure the message the user's device shows during an antivirus scan.
  required final pulumi.Input<
    GetZeroTrustGatewaySettingsSettingsAntivirusNotificationSettings
  >
  notificationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledDownloadPhase': enabledDownloadPhase,
      'enabledUploadPhase': enabledUploadPhase,
      'failClosed': failClosed,
      'notificationSettings':
          pulumi.Input.mapInputValue<
            GetZeroTrustGatewaySettingsSettingsAntivirusNotificationSettings,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledDownloadPhase: pulumi.decodeInput(
        map['enabledDownloadPhase'],
        pulumi.decodeBool,
      ),
      enabledUploadPhase: pulumi.decodeInput(
        map['enabledUploadPhase'],
        pulumi.decodeBool,
      ),
      failClosed: pulumi.decodeInput(map['failClosed'], pulumi.decodeBool),
      notificationSettings: pulumi.decodeObjectInput(
        map['notificationSettings'],
        GetZeroTrustGatewaySettingsSettingsAntivirusNotificationSettings
            .fromMap,
      ),
    );
  }
}
