// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_fulfillment_code_hook_fulfillment_updates_specification.dart';
import 'v2models_intent_fulfillment_code_hook_post_fulfillment_status_specification.dart';

class const V2modelsIntentFulfillmentCodeHook({
  /// Whether the fulfillment code hook is used. When active is false, the code hook doesn't run.
  final pulumi.Input<bool?>? active,

  /// Whether a Lambda function should be invoked to fulfill a specific intent.
  required final pulumi.Input<bool> enabled,

  /// Configuration block for settings for update messages sent to the user for long-running Lambda fulfillment functions. Fulfillment updates can be used only with streaming conversations. See `fulfillmentUpdatesSpecification`.
  final pulumi.Input<
    V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecification?
  >?
  fulfillmentUpdatesSpecification,

  /// Configuration block for settings for messages sent to the user for after the Lambda fulfillment function completes. Post-fulfillment messages can be sent for both streaming and non-streaming conversations. See `postFulfillmentStatusSpecification`.
  final pulumi.Input<
    V2modelsIntentFulfillmentCodeHookPostFulfillmentStatusSpecification?
  >?
  postFulfillmentStatusSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'enabled': enabled,
      'fulfillmentUpdatesSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecification,
            Map<String, dynamic>
          >(fulfillmentUpdatesSpecification, (value) => value.toMap()),
      'postFulfillmentStatusSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentFulfillmentCodeHookPostFulfillmentStatusSpecification,
            Map<String, dynamic>
          >(postFulfillmentStatusSpecification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      fulfillmentUpdatesSpecification: pulumi.decodeOptionalObjectInput(
        map['fulfillmentUpdatesSpecification'],
        V2modelsIntentFulfillmentCodeHookFulfillmentUpdatesSpecification
            .fromMap,
      ),
      postFulfillmentStatusSpecification: pulumi.decodeOptionalObjectInput(
        map['postFulfillmentStatusSpecification'],
        V2modelsIntentFulfillmentCodeHookPostFulfillmentStatusSpecification
            .fromMap,
      ),
    );
  }
}
