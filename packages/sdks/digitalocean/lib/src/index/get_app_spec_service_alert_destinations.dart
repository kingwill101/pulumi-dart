// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_service_alert_destinations_slack_webhook.dart';

class const GetAppSpecServiceAlertDestinations({
  final pulumi.Input<List<String>?>? emails,
  final pulumi.Input<List<GetAppSpecServiceAlertDestinationsSlackWebhook>?>?
  slackWebhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails': ?emails,
      'slackWebhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecServiceAlertDestinationsSlackWebhook>,
            List<Map<String, dynamic>>
          >(
            slackWebhooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecServiceAlertDestinationsSlackWebhook,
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
          GetAppSpecServiceAlertDestinationsSlackWebhook.fromMap,
        ),
      ),
    );
  }
}
