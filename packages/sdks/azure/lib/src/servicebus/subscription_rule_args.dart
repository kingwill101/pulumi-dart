// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_rule_correlation_filter.dart';

/// {@template pulumi_servicebus_subscription_rule_subscription_rule_args_doc}
/// The set of arguments for SubscriptionRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_subscription_rule_subscription_rule_args_doc}
class const SubscriptionRuleArgs({
  /// Represents set of actions written in SQL language-based syntax that is performed against a BrokeredMessage.
  final pulumi.Input<String?>? action,

  /// A `correlationFilter` block as documented below to be evaluated against a BrokeredMessage. Required when `filterType` is set to `CorrelationFilter`.
  final pulumi.Input<SubscriptionRuleCorrelationFilter?>? correlationFilter,

  /// Type of filter to be applied to a BrokeredMessage. Possible values are `SqlFilter` and `CorrelationFilter`.
  required final pulumi.Input<String> filterType,

  /// Specifies the name of the ServiceBus Subscription Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Represents a filter written in SQL language-based syntax that to be evaluated against a BrokeredMessage. Required when `filterType` is set to `SqlFilter`.
  final pulumi.Input<String?>? sqlFilter,

  /// The ID of the ServiceBus Subscription in which this Rule should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'correlationFilter':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionRuleCorrelationFilter,
            Map<String, dynamic>
          >(correlationFilter, (value) => value.toMap()),
      'filterType': filterType,
      'name': ?name,
      'sqlFilter': ?sqlFilter,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      correlationFilter: pulumi.decodeOptionalObjectInput(
        map['correlationFilter'],
        SubscriptionRuleCorrelationFilter.fromMap,
      ),
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sqlFilter: pulumi.decodeOptionalInput(
        map['sqlFilter'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
