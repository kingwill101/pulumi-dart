// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_properties_network_manager_scopes.dart';

/// {@template pulumi_network_network_manager_args_doc}
/// The set of arguments for NetworkManager.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_args_doc}
class const NetworkManagerArgs({
  /// A description of the network manager.
  final pulumi.Input<String?>? description,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the network manager.
  final pulumi.Input<String?>? networkManagerName,

  /// Scope Access.
  final pulumi.Input<List<dynamic>?>? networkManagerScopeAccesses,

  /// Scope of Network Manager.
  required final pulumi.Input<NetworkManagerPropertiesNetworkManagerScopes>
  networkManagerScopes,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'location': ?location,
      'networkManagerName': ?networkManagerName,
      'networkManagerScopeAccesses': ?networkManagerScopeAccesses,
      'networkManagerScopes':
          pulumi.Input.mapInputValue<
            NetworkManagerPropertiesNetworkManagerScopes,
            Map<String, dynamic>
          >(networkManagerScopes, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkManagerName: pulumi.decodeOptionalInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      networkManagerScopeAccesses: pulumi.decodeOptionalInput(
        map['networkManagerScopeAccesses'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      networkManagerScopes: pulumi.decodeObjectInput(
        map['networkManagerScopes'],
        NetworkManagerPropertiesNetworkManagerScopes.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
