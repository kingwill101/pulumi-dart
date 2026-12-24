// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NamespaceAuthorizationRule resources.
class const NamespaceAuthorizationRuleState({
  /// Grants listen access to this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? listen,

  /// Grants manage access to this Authorization Rule. When this property is `true` - both `listen` and `send` must be too. Defaults to `false`.
  final pulumi.Input<bool?>? manage,

  /// Specifies the name of the ServiceBus Namespace Authorization Rule resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the ServiceBus Namespace. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** At least one of the 3 permissions below needs to be set.
  final pulumi.Input<String?>? namespaceId,

  /// The Primary Connection String for the ServiceBus Namespace authorization Rule.
  final pulumi.Input<String?>? primaryConnectionString,

  /// The alias Primary Connection String for the ServiceBus Namespace, if the namespace is Geo DR paired.
  final pulumi.Input<String?>? primaryConnectionStringAlias,

  /// The Primary Key for the ServiceBus Namespace authorization Rule.
  final pulumi.Input<String?>? primaryKey,

  /// The Secondary Connection String for the ServiceBus Namespace authorization Rule.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// The alias Secondary Connection String for the ServiceBus Namespace
  final pulumi.Input<String?>? secondaryConnectionStringAlias,

  /// The Secondary Key for the ServiceBus Namespace authorization Rule.
  final pulumi.Input<String?>? secondaryKey,

  /// Grants send access to this Authorization Rule. Defaults to `false`.
  final pulumi.Input<bool?>? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listen': ?listen,
      'manage': ?manage,
      'name': ?name,
      'namespaceId': ?namespaceId,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryConnectionStringAlias': ?primaryConnectionStringAlias,
      'primaryKey': ?primaryKey,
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
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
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
