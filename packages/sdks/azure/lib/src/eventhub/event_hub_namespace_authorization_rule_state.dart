// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EventHubNamespaceAuthorizationRule resources.
class const EventHubNamespaceAuthorizationRuleState({
  /// Grants listen access to this this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? listen,

  /// Grants manage access to this this Authorization Rule. When this property is `true` - both `listen` and `send` must be too. Defaults to `false`.
  final pulumi.Input<bool?>? manage,

  /// Specifies the name of the Authorization Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the EventHub Namespace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? namespaceName,

  /// The Primary Connection String for the Authorization Rule.
  final pulumi.Input<String?>? primaryConnectionString,

  /// The alias of the Primary Connection String for the Authorization Rule, which is generated when disaster recovery is enabled.
  final pulumi.Input<String?>? primaryConnectionStringAlias,

  /// The Primary Key for the Authorization Rule.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group in which the EventHub Namespace exists. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** At least one of the 3 permissions below needs to be set.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Secondary Connection String for the Authorization Rule.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// The alias of the Secondary Connection String for the Authorization Rule, which is generated when disaster recovery is enabled.
  final pulumi.Input<String?>? secondaryConnectionStringAlias,

  /// The Secondary Key for the Authorization Rule.
  final pulumi.Input<String?>? secondaryKey,

  /// Grants send access to this this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      listen: pulumi.decodeOptionalInput(map['listen'], pulumi.decodeBool),
      manage: pulumi.decodeOptionalInput(map['manage'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      primaryConnectionString: pulumi.decodeOptionalInput(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryConnectionStringAlias: pulumi.decodeOptionalInput(
        map['primaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptionalInput(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryConnectionStringAlias: pulumi.decodeOptionalInput(
        map['secondaryConnectionStringAlias'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      send: pulumi.decodeOptionalInput(map['send'], pulumi.decodeBool),
    );
  }
}
