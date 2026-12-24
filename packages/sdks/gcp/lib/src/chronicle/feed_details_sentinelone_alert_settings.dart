// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_sentinelone_alert_settings_authentication.dart';

class const FeedDetailsSentineloneAlertSettings({
  /// HTTP header based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsSentineloneAlertSettingsAuthentication?>?
  authentication,

  /// Hostname of SentinelOne alert settings.
  final pulumi.Input<String?>? hostname,

  /// initialStartTime from when to fetch the alerts
  final pulumi.Input<String?>? initialStartTime,

  /// Is the customer subscribed to Alerts Api
  final pulumi.Input<bool?>? isAlertApiSubscribed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsSentineloneAlertSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'hostname': ?hostname,
      'initialStartTime': ?initialStartTime,
      'isAlertApiSubscribed': ?isAlertApiSubscribed,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsSentineloneAlertSettingsAuthentication.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      initialStartTime: pulumi.decodeOptionalInput(
        map['initialStartTime'],
        pulumi.decodeString,
      ),
      isAlertApiSubscribed: pulumi.decodeOptionalInput(
        map['isAlertApiSubscribed'],
        pulumi.decodeBool,
      ),
    );
  }
}
