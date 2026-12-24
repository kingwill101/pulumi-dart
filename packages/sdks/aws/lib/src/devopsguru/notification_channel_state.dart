// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'notification_channel_filters.dart';
import 'notification_channel_sns.dart';

/// Input properties used for looking up and filtering NotificationChannel resources.
class const NotificationChannelState({
  /// Filter configurations for the Amazon SNS notification topic. See the `filters` argument reference below.
  final pulumi.Input<NotificationChannelFilters?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// SNS noficiation channel configurations. See the `sns` argument reference below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<NotificationChannelSns?>? sns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationChannelFilters,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
      'region': ?region,
      'sns':
          ?pulumi.Input.mapOptionalInputValue<
            NotificationChannelSns,
            Map<String, dynamic>
          >(sns, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalObjectInput(
        map['filters'],
        NotificationChannelFilters.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sns: pulumi.decodeOptionalObjectInput(
        map['sns'],
        NotificationChannelSns.fromMap,
      ),
    );
  }
}
