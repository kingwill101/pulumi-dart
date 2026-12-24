// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber_setting.dart';

/// Notification settings.
class const ResourceProviderManifestPropertiesNotificationSettings({
  final pulumi.Input<List<SubscriberSetting>?>? subscriberSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subscriberSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriberSetting>,
            List<Map<String, dynamic>>
          >(
            subscriberSettings,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriberSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscriberSettings: pulumi.decodeOptionalInput(
        map['subscriberSettings'],
        (value) => pulumi.decodeObjectList(value, SubscriberSetting.fromMap),
      ),
    );
  }
}
