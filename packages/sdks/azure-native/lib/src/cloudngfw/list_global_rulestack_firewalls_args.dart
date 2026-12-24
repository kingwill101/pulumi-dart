// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_list_global_rulestack_firewalls_args_doc}
/// Arguments for listGlobalRulestackFirewalls.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_list_global_rulestack_firewalls_args_doc}
class const ListGlobalRulestackFirewallsArgs({
  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'globalRulestackName': globalRulestackName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
    );
  }
}
