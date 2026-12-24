// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistryCacheRule.
class const GetRegistryCacheRuleResult({
  final String? containerRegistryId,

  /// The ARM resource ID of the credential store which is associated with the cache rule.
  final String? credentialSetId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The name of the source repository path.
  final String? sourceRepo,

  /// The name of the new repository path to store artifacts.
  final String? targetRepo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRegistryId': ?containerRegistryId,
      'credentialSetId': ?credentialSetId,
      'id': ?id,
      'name': ?name,
      'sourceRepo': ?sourceRepo,
      'targetRepo': ?targetRepo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRegistryId: pulumi.decodeOptional(
        map['containerRegistryId'],
        pulumi.decodeString,
      ),
      credentialSetId: pulumi.decodeOptional(
        map['credentialSetId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sourceRepo: pulumi.decodeOptional(map['sourceRepo'], pulumi.decodeString),
      targetRepo: pulumi.decodeOptional(map['targetRepo'], pulumi.decodeString),
    );
  }
}
