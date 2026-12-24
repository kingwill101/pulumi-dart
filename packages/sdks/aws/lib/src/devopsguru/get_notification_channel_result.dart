// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_notification_channel_filter.dart';
import 'get_notification_channel_sn.dart';

/// Result data returned by getNotificationChannel.
class const GetNotificationChannelResult({
  /// Filter configurations for the Amazon SNS notification topic. See the `filters` attribute reference below.
  final List<GetNotificationChannelFilter>? filters,
  final String? id,
  final String? region,

  /// SNS noficiation channel configurations. See the `sns` attribute reference below.
  final List<GetNotificationChannelSn>? sns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNotificationChannelFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'region': ?region,
      'sns': ?switch (sns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNotificationChannelSn,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNotificationChannelFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sns: pulumi.decodeOptional(
        map['sns'],
        (value) =>
            pulumi.decodeObjectList(value, GetNotificationChannelSn.fromMap),
      ),
    );
  }
}
