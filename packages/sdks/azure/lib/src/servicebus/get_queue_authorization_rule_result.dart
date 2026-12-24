// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getQueueAuthorizationRule.
class const GetQueueAuthorizationRuleResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? listen,
  final bool? manage,
  final String? name,
  final String? namespaceName,

  /// The Primary Connection String for the ServiceBus Queue authorization Rule.
  final String? primaryConnectionString,

  /// The alias Primary Connection String for the ServiceBus Namespace, if the namespace is Geo DR paired.
  final String? primaryConnectionStringAlias,

  /// The Primary Key for the ServiceBus Queue authorization Rule.
  final String? primaryKey,
  final String? queueId,
  final String? queueName,
  final String? resourceGroupName,

  /// The Secondary Connection String for the ServiceBus Queue authorization Rule.
  final String? secondaryConnectionString,

  /// The alias Secondary Connection String for the ServiceBus Namespace
  final String? secondaryConnectionStringAlias,

  /// The Secondary Key for the ServiceBus Queue authorization Rule.
  final String? secondaryKey,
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
      'queueId': ?queueId,
      'queueName': ?queueName,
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
      queueId: pulumi.decodeOptional(map['queueId'], pulumi.decodeString),
      queueName: pulumi.decodeOptional(map['queueName'], pulumi.decodeString),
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
