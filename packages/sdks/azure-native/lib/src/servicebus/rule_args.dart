// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action.dart';
import 'correlation_filter.dart';
import 'filter_type.dart';
import 'sql_filter.dart';

/// {@template pulumi_servicebus_rule_args_doc}
/// The set of arguments for Rule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_rule_args_doc}
class const RuleArgs({
  /// Represents the filter actions which are allowed for the transformation of a message that have been matched by a filter expression.
  final pulumi.Input<Action?>? action,

  /// Properties of correlationFilter
  final pulumi.Input<CorrelationFilter?>? correlationFilter,

  /// Filter type that is evaluated against a BrokeredMessage.
  final pulumi.Input<FilterType?>? filterType,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The rule name.
  final pulumi.Input<String?>? ruleName,

  /// Properties of sqlFilter
  final pulumi.Input<SqlFilter?>? sqlFilter,

  /// The subscription name.
  required final pulumi.Input<String> subscriptionName,

  /// The topic name.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<Action, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'correlationFilter':
          ?pulumi.Input.mapOptionalInputValue<
            CorrelationFilter,
            Map<String, dynamic>
          >(correlationFilter, (value) => value.toMap()),
      'filterType': ?pulumi.Input.mapOptionalInputValue<FilterType, String>(
        filterType,
        (value) => value.wireValue,
      ),
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
      'sqlFilter':
          ?pulumi.Input.mapOptionalInputValue<SqlFilter, Map<String, dynamic>>(
            sqlFilter,
            (value) => value.toMap(),
          ),
      'subscriptionName': subscriptionName,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(map['action'], Action.fromMap),
      correlationFilter: pulumi.decodeOptionalObjectInput(
        map['correlationFilter'],
        CorrelationFilter.fromMap,
      ),
      filterType: pulumi.decodeEnumOptionalInput(
        map['filterType'],
        FilterType.fromValue,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      sqlFilter: pulumi.decodeOptionalObjectInput(
        map['sqlFilter'],
        SqlFilter.fromMap,
      ),
      subscriptionName: pulumi.decodeInput(
        map['subscriptionName'],
        pulumi.decodeString,
      ),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
    );
  }
}
