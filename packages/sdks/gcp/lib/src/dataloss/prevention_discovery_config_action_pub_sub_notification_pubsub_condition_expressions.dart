// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_action_pub_sub_notification_pubsub_condition_expressions_condition.dart';

class const PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressions({
  /// Conditions to apply to the expression
  /// Structure is documented below.
  final pulumi.Input<
    List<
      PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressionsCondition
    >?
  >?
  conditions,

  /// The operator to apply to the collection of conditions
  /// Possible values are: `OR`, `AND`.
  final pulumi.Input<String?>? logicalOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressionsCondition
            >,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressionsCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logicalOperator': ?logicalOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressionsCondition
              .fromMap,
        ),
      ),
      logicalOperator: pulumi.decodeOptionalInput(
        map['logicalOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
