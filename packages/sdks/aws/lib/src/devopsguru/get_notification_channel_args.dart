// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_notification_channel_filter.dart';
import 'get_notification_channel_sn.dart';

/// {@template pulumi_devopsguru_get_notification_channel_get_notification_channel_args_doc}
/// Arguments for getNotificationChannel.
/// {@endtemplate}
/// {@macro pulumi_devopsguru_get_notification_channel_get_notification_channel_args_doc}
class const GetNotificationChannelArgs({
  /// Filter configurations for the Amazon SNS notification topic. See the `filters` attribute reference below.
  final pulumi.Input<List<GetNotificationChannelFilter>?>? filters,

  /// Unique identifier for the notification channel.
  required final pulumi.Input<String> id,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// SNS noficiation channel configurations. See the `sns` attribute reference below.
  final pulumi.Input<List<GetNotificationChannelSn>?>? sns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetNotificationChannelFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetNotificationChannelFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'region': ?region,
      'sns':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetNotificationChannelSn>,
            List<Map<String, dynamic>>
          >(
            sns,
            (value) =>
                pulumi.Input.encodeList<
                  GetNotificationChannelSn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNotificationChannelFilter.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sns: pulumi.decodeOptionalInput(
        map['sns'],
        (value) =>
            pulumi.decodeObjectList(value, GetNotificationChannelSn.fromMap),
      ),
    );
  }
}
