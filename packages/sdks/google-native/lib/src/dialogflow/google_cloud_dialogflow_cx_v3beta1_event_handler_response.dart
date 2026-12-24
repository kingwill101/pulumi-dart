// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_fulfillment_response.dart';

/// An event handler specifies an event that can be handled during a session. When the specified event happens, the following actions are taken in order: * If there is a `trigger_fulfillment` associated with the event, it will be called. * If there is a `target_page` associated with the event, the session will transition into the specified page. * If there is a `target_flow` associated with the event, the session will transition into the specified flow.
class const GoogleCloudDialogflowCxV3beta1EventHandlerResponse({
  /// The name of the event to handle.
  required final pulumi.Input<String> event,

  /// The unique identifier of this event handler.
  required final pulumi.Input<String> name,

  /// The target flow to transition to. Format: `projects//locations//agents//flows/`.
  required final pulumi.Input<String> targetFlow,

  /// The target page to transition to. Format: `projects//locations//agents//flows//pages/`.
  required final pulumi.Input<String> targetPage,

  /// The fulfillment to call when the event occurs. Handling webhook errors with a fulfillment enabled with webhook could cause infinite loop. It is invalid to specify such fulfillment for a handler handling webhooks.
  required final pulumi.Input<GoogleCloudDialogflowCxV3beta1FulfillmentResponse>
  triggerFulfillment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'event': event,
      'name': name,
      'targetFlow': targetFlow,
      'targetPage': targetPage,
      'triggerFulfillment':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1FulfillmentResponse,
            Map<String, dynamic>
          >(triggerFulfillment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      event: pulumi.decodeInput(map['event'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetFlow: pulumi.decodeInput(map['targetFlow'], pulumi.decodeString),
      targetPage: pulumi.decodeInput(map['targetPage'], pulumi.decodeString),
      triggerFulfillment: pulumi.decodeObjectInput(
        map['triggerFulfillment'],
        GoogleCloudDialogflowCxV3beta1FulfillmentResponse.fromMap,
      ),
    );
  }
}
