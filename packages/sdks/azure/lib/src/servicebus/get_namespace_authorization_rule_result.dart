// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNamespaceAuthorizationRule.
class const GetNamespaceAuthorizationRuleResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? namespaceId,
  final String? namespaceName,

  /// The primary connection string for the authorization rule.
  final String? primaryConnectionString,

  /// The alias Primary Connection String for the ServiceBus Namespace, if the namespace is Geo DR paired.
  final String? primaryConnectionStringAlias,

  /// The primary access key for the authorization rule.
  final String? primaryKey,
  final String? resourceGroupName,

  /// The secondary connection string for the authorization rule.
  final String? secondaryConnectionString,

  /// The alias Secondary Connection String for the ServiceBus Namespace
  final String? secondaryConnectionStringAlias,

  /// The secondary access key for the authorization rule.
  final String? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryConnectionStringAlias': ?primaryConnectionStringAlias,
      'primaryKey': ?primaryKey,
      'resourceGroupName': ?resourceGroupName,
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryConnectionStringAlias': ?secondaryConnectionStringAlias,
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceId: pulumi.decodeOptional(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      primaryConnectionString: pulumi.decodeOptional(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryConnectionStringAlias: pulumi.decodeOptional(
        map['primaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptional(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryConnectionStringAlias: pulumi.decodeOptional(
        map['secondaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
