// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_forwarding_rules_rule.dart';

/// Result data returned by getForwardingRules.
class const GetForwardingRulesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The project name being queried.
  final String? project,

  /// The region being queried.
  final String? region,

  /// This is a list of the forwarding rules in the project. Each forwarding rule will list the backend, description, ip address. name, network, self link, service label, service name, and subnet.
  final List<GetForwardingRulesRule>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'project': ?project,
      'region': ?region,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetForwardingRulesRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetForwardingRulesRule.fromMap),
      ),
    );
  }
}
