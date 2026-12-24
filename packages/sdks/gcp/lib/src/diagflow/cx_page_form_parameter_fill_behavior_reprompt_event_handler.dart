// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_page_form_parameter_fill_behavior_reprompt_event_handler_trigger_fulfillment.dart';

class const CxPageFormParameterFillBehaviorRepromptEventHandler({
  /// The name of the event to handle.
  final pulumi.Input<String?>? event,

  /// (Output)
  /// The unique identifier of this event handler.
  final pulumi.Input<String?>? name,

  /// The target flow to transition to.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/flows/&lt;Flow ID&gt;.
  final pulumi.Input<String?>? targetFlow,

  /// The target page to transition to.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/flows/&lt;Flow ID&gt;/pages/&lt;Page ID&gt;.
  final pulumi.Input<String?>? targetPage,

  /// The fulfillment to call when the event occurs. Handling webhook errors with a fulfillment enabled with webhook could cause infinite loop. It is invalid to specify such fulfillment for a handler handling webhooks.
  /// Structure is documented below.
  final pulumi.Input<
    CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillment?
  >?
  triggerFulfillment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'event': ?event,
      'name': ?name,
      'targetFlow': ?targetFlow,
      'targetPage': ?targetPage,
      'triggerFulfillment':
          ?pulumi.Input.mapOptionalInputValue<
            CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillment,
            Map<String, dynamic>
          >(triggerFulfillment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      event: pulumi.decodeOptionalInput(map['event'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      targetFlow: pulumi.decodeOptionalInput(
        map['targetFlow'],
        pulumi.decodeString,
      ),
      targetPage: pulumi.decodeOptionalInput(
        map['targetPage'],
        pulumi.decodeString,
      ),
      triggerFulfillment: pulumi.decodeOptionalObjectInput(
        map['triggerFulfillment'],
        CxPageFormParameterFillBehaviorRepromptEventHandlerTriggerFulfillment
            .fromMap,
      ),
    );
  }
}
