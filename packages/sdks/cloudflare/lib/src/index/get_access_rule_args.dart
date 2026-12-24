// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_access_rule_filter.dart';

/// {@template pulumi_index_get_access_rule_get_access_rule_args_doc}
/// Arguments for getAccessRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_access_rule_get_access_rule_args_doc}
class const GetAccessRuleArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetAccessRuleFilter?>? filter,

  /// Unique identifier for a rule.
  final pulumi.Input<String?>? ruleId,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetAccessRuleFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'ruleId': ?ruleId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetAccessRuleFilter.fromMap,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
