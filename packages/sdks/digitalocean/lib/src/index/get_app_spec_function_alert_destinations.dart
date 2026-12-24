// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_function_alert_destinations_slack_webhook.dart';

class const GetAppSpecFunctionAlertDestinations({
  final pulumi.Input<List<String>?>? emails,
  final pulumi.Input<List<GetAppSpecFunctionAlertDestinationsSlackWebhook>?>?
  slackWebhooks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emails': ?emails,
      'slackWebhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecFunctionAlertDestinationsSlackWebhook>,
            List<Map<String, dynamic>>
          >(
            slackWebhooks,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecFunctionAlertDestinationsSlackWebhook,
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
          GetAppSpecFunctionAlertDestinationsSlackWebhook.fromMap,
        ),
      ),
    );
  }
}
