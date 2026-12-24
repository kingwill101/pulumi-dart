// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_firewall_rule.dart';

/// {@template pulumi_index_database_firewall_database_firewall_args_doc}
/// The set of arguments for DatabaseFirewall.
/// {@endtemplate}
/// {@macro pulumi_index_database_firewall_database_firewall_args_doc}
class const DatabaseFirewallArgs({
  /// The ID of the target database cluster.
  required final pulumi.Input<String> clusterId,

  /// A rule specifying a resource allowed to access the database cluster. The following arguments must be specified:
  required final pulumi.Input<List<DatabaseFirewallRule>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'rules':
          pulumi.Input.mapInputValue<
            List<DatabaseFirewallRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseFirewallRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, DatabaseFirewallRule.fromMap),
      ),
    );
  }
}
