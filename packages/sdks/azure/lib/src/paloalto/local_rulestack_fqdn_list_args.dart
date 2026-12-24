// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_paloalto_local_rulestack_fqdn_list_local_rulestack_fqdn_list_args_doc}
/// The set of arguments for LocalRulestackFqdnList.
/// {@endtemplate}
/// {@macro pulumi_paloalto_local_rulestack_fqdn_list_local_rulestack_fqdn_list_args_doc}
class const LocalRulestackFqdnListArgs({
  /// The comment for Audit purposes.
  final pulumi.Input<String?>? auditComment,

  /// The description for the FQDN List.
  final pulumi.Input<String?>? description,

  /// Specifies a list of Fully Qualified Domain Names.
  required final pulumi.Input<List<String>> fullyQualifiedDomainNames,

  /// The name which should be used for this Palo Alto Local Rulestack FQDN List.
  final pulumi.Input<String?>? name,

  /// The ID of the TODO. Changing this forces a new Palo Alto Local Rulestack FQDN List to be created.
  required final pulumi.Input<String> rulestackId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'fullyQualifiedDomainNames': fullyQualifiedDomainNames,
      'name': ?name,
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
      fullyQualifiedDomainNames: pulumi.decodeInput(
        map['fullyQualifiedDomainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rulestackId: pulumi.decodeInput(map['rulestackId'], pulumi.decodeString),
    );
  }
}
