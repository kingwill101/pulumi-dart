// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_email_notification_settings_response.dart';

class const MonitorNotificationSettingsResponse({
  /// The AML notification email settings.
  final pulumi.Input<MonitorEmailNotificationSettingsResponse?>?
  emailNotificationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailNotificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorEmailNotificationSettingsResponse,
            Map<String, dynamic>
          >(emailNotificationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailNotificationSettings: pulumi.decodeOptionalObjectInput(
        map['emailNotificationSettings'],
        MonitorEmailNotificationSettingsResponse.fromMap,
      ),
    );
  }
}
