// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_routing_rule_filter.dart';

/// {@template pulumi_index_get_email_routing_rule_get_email_routing_rule_args_doc}
/// Arguments for getEmailRoutingRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_routing_rule_get_email_routing_rule_args_doc}
class const GetEmailRoutingRuleArgs({
  final pulumi.Input<GetEmailRoutingRuleFilter?>? filter,

  /// Routing rule identifier.
  final pulumi.Input<String?>? ruleIdentifier,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetEmailRoutingRuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'ruleIdentifier': ?ruleIdentifier,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetEmailRoutingRuleFilter.fromMap,
      ),
      ruleIdentifier: pulumi.decodeOptionalInput(
        map['ruleIdentifier'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
