// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscriber_setting_response.dart';

/// Notification settings.
class const ResourceProviderManifestPropertiesNotificationSettingsResponse({
  final pulumi.Input<List<SubscriberSettingResponse>?>? subscriberSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subscriberSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriberSettingResponse>,
            List<Map<String, dynamic>>
          >(
            subscriberSettings,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriberSettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscriberSettings: pulumi.decodeOptionalInput(
        map['subscriberSettings'],
        (value) =>
            pulumi.decodeObjectList(value, SubscriberSettingResponse.fromMap),
      ),
    );
  }
}
