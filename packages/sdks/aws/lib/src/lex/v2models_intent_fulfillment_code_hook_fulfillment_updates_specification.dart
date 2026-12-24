// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_fulfillment_code_hook_fulfillment_updates_specification_start_response.dart';
import 'v2models_intent_fulfillment_code_hook_fulfillment_updates_specification_update_response.dart';

class const V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecification({
  /// Whether fulfillment updates are sent to the user. When this field is true, updates are sent. If the active field is set to true, the `startResponse`, `updateResponse`, and `timeoutInSeconds` fields are required.
  required final pulumi.Input<bool> active,

  /// Configuration block for the message sent to users when the fulfillment Lambda functions starts running.
  final pulumi.Input<
    V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecificationStartResponse?
  >?
  startResponse,

  /// Length of time that the fulfillment Lambda function should run before it times out.
  final pulumi.Input<int?>? timeoutInSeconds,

  /// Configuration block for messages sent periodically to the user while the fulfillment Lambda function is running.
  final pulumi.Input<
    V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecificationUpdateResponse?
  >?
  updateResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'startResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecificationStartResponse,
            Map<String, dynamic>
          >(startResponse, (value) => value.toMap()),
      'timeoutInSeconds': ?timeoutInSeconds,
      'updateResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecificationUpdateResponse,
            Map<String, dynamic>
          >(updateResponse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      startResponse: pulumi.decodeOptionalObjectInput(
        map['startResponse'],
        V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecificationStartResponse
            .fromMap,
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      updateResponse: pulumi.decodeOptionalObjectInput(
        map['updateResponse'],
        V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecificationUpdateResponse
            .fromMap,
      ),
    );
  }
}
