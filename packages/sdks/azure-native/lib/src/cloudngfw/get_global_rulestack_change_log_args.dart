// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_get_global_rulestack_change_log_args_doc}
/// Arguments for getGlobalRulestackChangeLog.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_get_global_rulestack_change_log_args_doc}
class const GetGlobalRulestackChangeLogArgs({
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
