// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNamespaceAuthorizationRule.
class const GetNamespaceAuthorizationRuleResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Does this Authorization Rule have permissions to Listen to the Event Hub?
  final bool? listen,

  /// Does this Authorization Rule have permissions to Manage to the Event Hub?
  final bool? manage,
  final String? name,
  final String? namespaceName,

  /// The Primary Connection String for the Event Hubs authorization Rule.
  final String? primaryConnectionString,

  /// The alias of the Primary Connection String for the Event Hubs authorization Rule.
  final String? primaryConnectionStringAlias,

  /// The Primary Key for the Event Hubs authorization Rule.
  final String? primaryKey,
  final String? resourceGroupName,

  /// The Secondary Connection String for the Event Hubs authorization Rule.
  final String? secondaryConnectionString,

  /// The alias of the Secondary Connection String for the Event Hubs authorization Rule.
  final String? secondaryConnectionStringAlias,

  /// The Secondary Key for the Event Hubs authorization Rule.
  final String? secondaryKey,

  /// Does this Authorization Rule have permissions to Send to the Event Hub?
  final bool? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'listen': ?listen,
      'manage': ?manage,
      'name': ?name,
      'namespaceName': ?namespaceName,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryConnectionStringAlias': ?primaryConnectionStringAlias,
      'primaryKey': ?primaryKey,
      'resourceGroupName': ?resourceGroupName,
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryConnectionStringAlias': ?secondaryConnectionStringAlias,
      'secondaryKey': ?secondaryKey,
      'send': ?send,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      listen: pulumi.decodeOptional(map['listen'], pulumi.decodeBool),
      manage: pulumi.decodeOptional(map['manage'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
      send: pulumi.decodeOptional(map['send'], pulumi.decodeBool),
    );
  }
}
