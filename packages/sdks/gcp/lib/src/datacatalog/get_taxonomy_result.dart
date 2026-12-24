// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTaxonomy.
class const GetTaxonomyResult({
  /// A list of policy types activated for this taxonomy.
  final List<String>? activatedPolicyTypes,

  /// The description of the taxonomy.
  final String? description,
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The full resource name of the taxonomy.
  final String? name,
  final String? project,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedPolicyTypes': ?activatedPolicyTypes,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activatedPolicyTypes: pulumi.decodeOptional(
        map['activatedPolicyTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
