// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EventHubAuthorizationRule resources.
class const EventHubAuthorizationRuleState({
  /// Specifies the name of the EventHub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? eventhubName,

  /// Does this Authorization Rule have permissions to Listen to the Event Hub? Defaults to `false`.
  final pulumi.Input<bool?>? listen,

  /// Does this Authorization Rule have permissions to Manage to the Event Hub? When this property is `true` - both `listen` and `send` must be too. Defaults to `false`.
  final pulumi.Input<bool?>? manage,

  /// Specifies the name of the EventHub Authorization Rule resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the grandparent EventHub Namespace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? namespaceName,

  /// The Primary Connection String for the Event Hubs authorization Rule.
  final pulumi.Input<String?>? primaryConnectionString,

  /// The alias of the Primary Connection String for the Event Hubs authorization Rule, which is generated when disaster recovery is enabled.
  final pulumi.Input<String?>? primaryConnectionStringAlias,

  /// The Primary Key for the Event Hubs authorization Rule.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group in which the EventHub Namespace exists. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** At least one of the 3 permissions below needs to be set.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Secondary Connection String for the Event Hubs Authorization Rule.
  final pulumi.Input<String?>? secondaryConnectionString,

  /// The alias of the Secondary Connection String for the Event Hubs Authorization Rule, which is generated when disaster recovery is enabled.
  final pulumi.Input<String?>? secondaryConnectionStringAlias,

  /// The Secondary Key for the Event Hubs Authorization Rule.
  final pulumi.Input<String?>? secondaryKey,

  /// Does this Authorization Rule have permissions to Send to the Event Hub? Defaults to `false`.
  final pulumi.Input<bool?>? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubName': ?eventhubName,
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
      eventhubName: pulumi.decodeOptionalInput(
        map['eventhubName'],
        pulumi.decodeString,
      ),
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
