// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LocalRulestackPrefixList resources.
class const LocalRulestackPrefixListState({
  /// The comment for Audit purposes.
  final pulumi.Input<String?>? auditComment,

  /// The description for the Prefix List.
  final pulumi.Input<String?>? description,

  /// The name which should be used for this Palo Alto Local Rulestack Prefix List.
  final pulumi.Input<String?>? name,

  /// Specifies a list of Prefixes.
  final pulumi.Input<List<String>?>? prefixLists,

  /// The ID of the Local Rulestack on which to create this Prefix List. Changing this forces a new Palo Alto Local Rulestack Prefix List to be created.
  final pulumi.Input<String?>? rulestackId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'name': ?name,
      'prefixLists': ?prefixLists,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefixLists: pulumi.decodeOptionalInput(
        map['prefixLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rulestackId: pulumi.decodeOptionalInput(
        map['rulestackId'],
        pulumi.decodeString,
      ),
    );
  }
}
