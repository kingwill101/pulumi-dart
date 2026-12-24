// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_service_alert_destinations_slack_webhook.dart';

class const AppSpecServiceAlertDestinations({
  /// Determines which emails receive alerts. The emails must be team members. If not set, the team's email is used by default.
  final pulumi.Input<List<String>?>? emails,

  /// Determines which slack channels or users receive alerts.
  final pulumi.Input<List<AppSpecServiceAlertDestinationsSlackWebhook>?>?
  slackWebhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails': ?emails,
      'slackWebhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecServiceAlertDestinationsSlackWebhook>,
            List<Map<String, dynamic>>
          >(
            slackWebhooks,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecServiceAlertDestinationsSlackWebhook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emails: pulumi.decodeOptionalInput(
        map['emails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slackWebhooks: pulumi.decodeOptionalInput(
        map['slackWebhooks'],
        (value) => pulumi.decodeObjectList(
          value,
          AppSpecServiceAlertDestinationsSlackWebhook.fromMap,
        ),
      ),
    );
  }
}
