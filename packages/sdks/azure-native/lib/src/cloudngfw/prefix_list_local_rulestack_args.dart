// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_prefix_list_local_rulestack_args_doc}
/// The set of arguments for PrefixListLocalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_prefix_list_local_rulestack_args_doc}
class const PrefixListLocalRulestackArgs({
  /// comment for this object
  final pulumi.Input<String?>? auditComment,

  /// prefix description
  final pulumi.Input<String?>? description,

  /// LocalRulestack resource name
  required final pulumi.Input<String> localRulestackName,

  /// Local Rule priority
  final pulumi.Input<String?>? name,

  /// prefix list
  required final pulumi.Input<List<String>> prefixList,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'localRulestackName': localRulestackName,
      'name': ?name,
      'prefixList': prefixList,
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
      localRulestackName: pulumi.decodeInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefixList: pulumi.decodeInput(
        map['prefixList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
