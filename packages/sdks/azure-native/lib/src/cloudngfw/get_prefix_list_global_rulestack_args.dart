// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_get_prefix_list_global_rulestack_args_doc}
/// Arguments for getPrefixListGlobalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_get_prefix_list_global_rulestack_args_doc}
class const GetPrefixListGlobalRulestackArgs({
  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,

  /// Local Rule priority
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalRulestackName': globalRulestackName,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
