// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_flow_transition_route_trigger_fulfillment.dart';

class const CxFlowTransitionRoute({
  /// The condition to evaluate against form parameters or session parameters.
  /// At least one of intent or condition must be specified. When both intent and condition are specified, the transition can only happen when both are fulfilled.
  final pulumi.Input<String?>? condition,

  /// The unique identifier of an Intent.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/intents/&lt;Intent ID&gt;. Indicates that the transition can only happen when the given intent is matched. At least one of intent or condition must be specified. When both intent and condition are specified, the transition can only happen when both are fulfilled.
  final pulumi.Input<String?>? intent,

  /// (Output)
  /// The unique identifier of this transition route.
  final pulumi.Input<String?>? name,

  /// The target flow to transition to.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/flows/&lt;Flow ID&gt;.
  final pulumi.Input<String?>? targetFlow,

  /// The target page to transition to.
  /// Format: projects/&lt;Project ID&gt;/locations/&lt;Location ID&gt;/agents/&lt;Agent ID&gt;/flows/&lt;Flow ID&gt;/pages/&lt;Page ID&gt;.
  final pulumi.Input<String?>? targetPage,

  /// The fulfillment to call when the condition is satisfied. At least one of triggerFulfillment and target must be specified. When both are defined, triggerFulfillment is executed first.
  /// Structure is documented below.
  final pulumi.Input<CxFlowTransitionRouteTriggerFulfillment?>?
  triggerFulfillment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'intent': ?intent,
      'name': ?name,
      'targetFlow': ?targetFlow,
      'targetPage': ?targetPage,
      'triggerFulfillment':
          ?pulumi.Input.mapOptionalInputValue<
            CxFlowTransitionRouteTriggerFulfillment,
            Map<String, dynamic>
          >(triggerFulfillment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      intent: pulumi.decodeOptionalInput(map['intent'], pulumi.decodeString),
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
        CxFlowTransitionRouteTriggerFulfillment.fromMap,
      ),
    );
  }
}
