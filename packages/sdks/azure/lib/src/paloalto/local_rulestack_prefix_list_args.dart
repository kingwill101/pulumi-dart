// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_paloalto_local_rulestack_prefix_list_local_rulestack_prefix_list_args_doc}
/// The set of arguments for LocalRulestackPrefixList.
/// {@endtemplate}
/// {@macro pulumi_paloalto_local_rulestack_prefix_list_local_rulestack_prefix_list_args_doc}
class const LocalRulestackPrefixListArgs({
  /// The comment for Audit purposes.
  final pulumi.Input<String?>? auditComment,

  /// The description for the Prefix List.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Palo Alto Local Rulestack Prefix List.
  final pulumi.Input<String?>? name,

  /// Specifies a list of Prefixes.
  required final pulumi.Input<List<String>> prefixLists,

  /// The ID of the Local Rulestack on which to create this Prefix List. Changing this forces a new Palo Alto Local Rulestack Prefix List to be created.
  required final pulumi.Input<String> rulestackId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'name': ?name,
      'prefixLists': prefixLists,
      'rulestackId': rulestackId,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefixLists: pulumi.decodeInput(
        map['prefixLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rulestackId: pulumi.decodeInput(map['rulestackId'], pulumi.decodeString),
    );
  }
}
