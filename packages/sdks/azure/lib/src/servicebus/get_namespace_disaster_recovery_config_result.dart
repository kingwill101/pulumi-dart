// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNamespaceDisasterRecoveryConfig.
class const GetNamespaceDisasterRecoveryConfigResult({
  final String? aliasAuthorizationRuleId,

  /// The primary access key for the authorization rule `RootManageSharedAccessKey`.
  final String? defaultPrimaryKey,

  /// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
  final String? defaultSecondaryKey,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? namespaceId,
  final String? namespaceName,

  /// The ID of the Service Bus Namespace to replicate to.
  final String? partnerNamespaceId,

  /// The alias Primary Connection String for the ServiceBus Namespace.
  final String? primaryConnectionStringAlias,
  final String? resourceGroupName,

  /// The alias Secondary Connection String for the ServiceBus Namespace
  final String? secondaryConnectionStringAlias,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasAuthorizationRuleId': ?aliasAuthorizationRuleId,
      'defaultPrimaryKey': ?defaultPrimaryKey,
      'defaultSecondaryKey': ?defaultSecondaryKey,
      'id': ?id,
      'name': ?name,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'partnerNamespaceId': ?partnerNamespaceId,
      'primaryConnectionStringAlias': ?primaryConnectionStringAlias,
      'resourceGroupName': ?resourceGroupName,
      'secondaryConnectionStringAlias': ?secondaryConnectionStringAlias,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasAuthorizationRuleId: pulumi.decodeOptional(
        map['aliasAuthorizationRuleId'],
        pulumi.decodeString,
      ),
      defaultPrimaryKey: pulumi.decodeOptional(
        map['defaultPrimaryKey'],
        pulumi.decodeString,
      ),
      defaultSecondaryKey: pulumi.decodeOptional(
        map['defaultSecondaryKey'],
        pulumi.decodeString,
      ),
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
      partnerNamespaceId: pulumi.decodeOptional(
        map['partnerNamespaceId'],
        pulumi.decodeString,
      ),
      primaryConnectionStringAlias: pulumi.decodeOptional(
        map['primaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryConnectionStringAlias: pulumi.decodeOptional(
        map['secondaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
    );
  }
}
