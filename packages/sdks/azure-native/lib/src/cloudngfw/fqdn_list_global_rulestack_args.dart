// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_fqdn_list_global_rulestack_args_doc}
/// The set of arguments for FqdnListGlobalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_fqdn_list_global_rulestack_args_doc}
class const FqdnListGlobalRulestackArgs({
  /// comment for this object
  final pulumi.Input<String?>? auditComment,

  /// fqdn object description
  final pulumi.Input<String?>? description,

  /// fqdn list
  required final pulumi.Input<List<String>> fqdnList,

  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,

  /// fqdn list name
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'fqdnList': fqdnList,
      'globalRulestackName': globalRulestackName,
      'name': ?name,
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
      fqdnList: pulumi.decodeInput(
        map['fqdnList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
