// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_simple_response_response.dart';

/// The collection of simple response candidates. This message in `QueryResult.fulfillment_messages` and `WebhookResponse.fulfillment_messages` should contain only one `SimpleResponse`.
class const GoogleCloudDialogflowV2IntentMessageSimpleResponsesResponse({
  /// The list of simple responses.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2IntentMessageSimpleResponseResponse>
  >
  simpleResponses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'simpleResponses':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2IntentMessageSimpleResponseResponse>,
            List<Map<String, dynamic>>
          >(
            simpleResponses,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2IntentMessageSimpleResponseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      simpleResponses: pulumi.decodeInput(
        map['simpleResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2IntentMessageSimpleResponseResponse.fromMap,
        ),
      ),
    );
  }
}
