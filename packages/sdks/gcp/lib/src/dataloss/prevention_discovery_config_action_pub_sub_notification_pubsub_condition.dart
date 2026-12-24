// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_discovery_config_action_pub_sub_notification_pubsub_condition_expressions.dart';

class const PreventionDiscoveryConfigActionPubSubNotificationPubsubCondition({
  /// An expression
  /// Structure is documented below.
  final pulumi.Input<
    PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressions?
  >?
  expressions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressions':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressions,
            Map<String, dynamic>
          >(expressions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressions: pulumi.decodeOptionalObjectInput(
        map['expressions'],
        PreventionDiscoveryConfigActionPubSubNotificationPubsubConditionExpressions
            .fromMap,
      ),
    );
  }
}
