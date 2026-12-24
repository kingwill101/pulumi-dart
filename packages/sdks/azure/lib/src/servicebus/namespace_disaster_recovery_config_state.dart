// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NamespaceDisasterRecoveryConfig resources.
class const NamespaceDisasterRecoveryConfigState({
  /// The Shared access policies used to access the connection string for the alias.
  final pulumi.Input<String?>? aliasAuthorizationRuleId,

  /// The primary access key for the authorization rule `RootManageSharedAccessKey`.
  final pulumi.Input<String?>? defaultPrimaryKey,

  /// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
  final pulumi.Input<String?>? defaultSecondaryKey,

  /// Specifies the name of the Disaster Recovery Config. This is the alias DNS name that will be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Service Bus Namespace to replicate to.
  final pulumi.Input<String?>? partnerNamespaceId,

  /// The alias Primary Connection String for the ServiceBus Namespace.
  final pulumi.Input<String?>? primaryConnectionStringAlias,

  /// The ID of the primary Service Bus Namespace to replicate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? primaryNamespaceId,

  /// The alias Secondary Connection String for the ServiceBus Namespace
  final pulumi.Input<String?>? secondaryConnectionStringAlias,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasAuthorizationRuleId': ?aliasAuthorizationRuleId,
      'defaultPrimaryKey': ?defaultPrimaryKey,
      'defaultSecondaryKey': ?defaultSecondaryKey,
      'name': ?name,
      'partnerNamespaceId': ?partnerNamespaceId,
      'primaryConnectionStringAlias': ?primaryConnectionStringAlias,
      'primaryNamespaceId': ?primaryNamespaceId,
      'secondaryConnectionStringAlias': ?secondaryConnectionStringAlias,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasAuthorizationRuleId: pulumi.decodeOptionalInput(
        map['aliasAuthorizationRuleId'],
        pulumi.decodeString,
      ),
      defaultPrimaryKey: pulumi.decodeOptionalInput(
        map['defaultPrimaryKey'],
        pulumi.decodeString,
      ),
      defaultSecondaryKey: pulumi.decodeOptionalInput(
        map['defaultSecondaryKey'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partnerNamespaceId: pulumi.decodeOptionalInput(
        map['partnerNamespaceId'],
        pulumi.decodeString,
      ),
      primaryConnectionStringAlias: pulumi.decodeOptionalInput(
        map['primaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
      primaryNamespaceId: pulumi.decodeOptionalInput(
        map['primaryNamespaceId'],
        pulumi.decodeString,
      ),
      secondaryConnectionStringAlias: pulumi.decodeOptionalInput(
        map['secondaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
    );
  }
}
