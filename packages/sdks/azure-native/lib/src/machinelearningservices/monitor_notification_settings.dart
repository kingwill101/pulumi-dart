// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_email_notification_settings.dart';

class const MonitorNotificationSettings({
  /// The AML notification email settings.
  final pulumi.Input<MonitorEmailNotificationSettings?>?
  emailNotificationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailNotificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorEmailNotificationSettings,
            Map<String, dynamic>
          >(emailNotificationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailNotificationSettings: pulumi.decodeOptionalObjectInput(
        map['emailNotificationSettings'],
        MonitorEmailNotificationSettings.fromMap,
      ),
    );
  }
}
