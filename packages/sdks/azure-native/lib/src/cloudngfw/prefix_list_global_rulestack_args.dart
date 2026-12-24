// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_prefix_list_global_rulestack_args_doc}
/// The set of arguments for PrefixListGlobalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_prefix_list_global_rulestack_args_doc}
class const PrefixListGlobalRulestackArgs({
  /// comment for this object
  final pulumi.Input<String?>? auditComment,

  /// prefix description
  final pulumi.Input<String?>? description,

  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,

  /// Local Rule priority
  final pulumi.Input<String?>? name,

  /// prefix list
  required final pulumi.Input<List<String>> prefixList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'globalRulestackName': globalRulestackName,
      'name': ?name,
      'prefixList': prefixList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditComment: pulumi.decodeOptionalInput(
        map['auditComment'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefixList: pulumi.decodeInput(
        map['prefixList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
