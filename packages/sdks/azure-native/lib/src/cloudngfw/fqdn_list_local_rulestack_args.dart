// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_fqdn_list_local_rulestack_args_doc}
/// The set of arguments for FqdnListLocalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_fqdn_list_local_rulestack_args_doc}
class const FqdnListLocalRulestackArgs({
  /// comment for this object
  final pulumi.Input<String?>? auditComment,

  /// fqdn object description
  final pulumi.Input<String?>? description,

  /// fqdn list
  required final pulumi.Input<List<String>> fqdnList,

  /// LocalRulestack resource name
  required final pulumi.Input<String> localRulestackName,

  /// fqdn list name
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'fqdnList': fqdnList,
      'localRulestackName': localRulestackName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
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
      localRulestackName: pulumi.decodeInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
