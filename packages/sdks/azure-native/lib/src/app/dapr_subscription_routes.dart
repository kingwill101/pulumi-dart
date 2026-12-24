// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dapr_subscription_route_rule.dart';

/// Dapr PubSub Event Subscription Routes configuration.
class const DaprSubscriptionRoutes({
  /// The default path to deliver events that do not match any of the rules.
  final pulumi.Input<String?>? default_,

  /// The list of Dapr PubSub Event Subscription Route Rules.
  final pulumi.Input<List<DaprSubscriptionRouteRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaprSubscriptionRouteRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  DaprSubscriptionRouteRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, DaprSubscriptionRouteRule.fromMap),
      ),
    );
  }
}
