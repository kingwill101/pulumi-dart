// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LocalRulestackFqdnList resources.
class const LocalRulestackFqdnListState({
  /// The comment for Audit purposes.
  final pulumi.Input<String?>? auditComment,

  /// The description for the FQDN List.
  final pulumi.Input<String?>? description,

  /// Specifies a list of Fully Qualified Domain Names.
  final pulumi.Input<List<String>?>? fullyQualifiedDomainNames,

  /// The name which should be used for this Palo Alto Local Rulestack FQDN List.
  final pulumi.Input<String?>? name,

  /// The ID of the TODO. Changing this forces a new Palo Alto Local Rulestack FQDN List to be created.
  final pulumi.Input<String?>? rulestackId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'fullyQualifiedDomainNames': ?fullyQualifiedDomainNames,
      'name': ?name,
      'rulestackId': ?rulestackId,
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
      fullyQualifiedDomainNames: pulumi.decodeOptionalInput(
        map['fullyQualifiedDomainNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rulestackId: pulumi.decodeOptionalInput(
        map['rulestackId'],
        pulumi.decodeString,
      ),
    );
  }
}
