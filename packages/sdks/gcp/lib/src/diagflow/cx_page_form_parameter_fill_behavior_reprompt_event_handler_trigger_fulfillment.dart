// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_page_form_parameter_fill_behavior_reprompt_event_handler_trigger_fulfillment_conditional_case.dart';
import 'cx_page_form_parameter_fill_behavior_reprompt_event_handler_trigger_fulfillment_message.dart';
import 'cx_page_form_parameter_fill_behavior_reprompt_event_handler_trigger_fulfillment_set_parameter_action.dart';

class const CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillment({
  /// Conditional cases for this fulfillment.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentConditionalCase
    >?
  >?
  conditionalCases,

  /// The list of rich message responses to present to the user.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentMessage
    >?
  >?
  messages,

  /// Whether Dialogflow should return currently queued fulfillment response messages in streaming APIs. If a webhook is specified, it happens before Dialogflow invokes webhook. Warning: 1) This flag only affects streaming API. Responses are still queued and returned once in non-streaming API. 2) The flag can be enabled in any fulfillment but only the first 3 partial responses will be returned. You may only want to apply it to fulfillments that have slow webhooks.
  final pulumi.Input<bool?>? returnPartialResponses,

  /// Set parameter values before executing the webhook.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentSetParameterAction
    >?
  >?
  setParameterActions,

  /// The tag used by the webhook to identify which fulfillment is being called. This field is required if webhook is specified.
  final pulumi.Input<String?>? tag,

  /// The webhook to call. Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/webhooks/&lt;Webhook ID&gt;.
  final pulumi.Input<String?>? webhook,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalCases':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentConditionalCase
            >,
            List<Map<String, dynamic>>
          >(
            conditionalCases,
            (value) =>
                pulumi.Input.encodeList<
                  CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentConditionalCase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'messages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentMessage
            >,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'returnPartialResponses': ?returnPartialResponses,
      'setParameterActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentSetParameterAction
            >,
            List<Map<String, dynamic>>
          >(
            setParameterActions,
            (value) =>
                pulumi.Input.encodeList<
                  CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentSetParameterAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tag': ?tag,
      'webhook': ?webhook,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalCases: pulumi.decodeOptionalInput(
        map['conditionalCases'],
        (value) => pulumi.decodeObjectList(
          value,
          CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentConditionalCase
              .fromMap,
        ),
      ),
      messages: pulumi.decodeOptionalInput(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentMessage
              .fromMap,
        ),
      ),
      returnPartialResponses: pulumi.decodeOptionalInput(
        map['returnPartialResponses'],
        pulumi.decodeBool,
      ),
      setParameterActions: pulumi.decodeOptionalInput(
        map['setParameterActions'],
        (value) => pulumi.decodeObjectList(
          value,
          CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillmentSetParameterAction
              .fromMap,
        ),
      ),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      webhook: pulumi.decodeOptionalInput(map['webhook'], pulumi.decodeString),
    );
  }
}
