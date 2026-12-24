// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_cross_tenant_scope.dart';
import 'network_manager_scope.dart';

/// Input properties used for looking up and filtering NetworkManager resources.
class const NetworkManagerState({
  /// One or more `crossTenantScopes` blocks as defined below.
  final pulumi.Input<List<NetworkManagerCrossTenantScope>?>? crossTenantScopes,

  /// A description of the Network Manager.
  final pulumi.Input<String?>? description,

  /// Specifies the Azure Region where the Network Manager should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Network Manager. Changing this forces a new Network Manager to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the Resource Group where the Network Manager should exist. Changing this forces a new Network Manager to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `scope` block as defined below.
  final pulumi.Input<NetworkManagerScope?>? scope,

  /// A list of configuration deployment types. Possible values are `Connectivity`, `SecurityAdmin` and `Routing`, which specify whether Connectivity Configuration, Security Admin Configuration or Routing Configuration are allowed for the Network Manager.
  final pulumi.Input<List<String>?>? scopeAccesses,

  /// A mapping of tags which should be assigned to the Network Manager.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossTenantScopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkManagerCrossTenantScope>,
            List<Map<String, dynamic>>
          >(
            crossTenantScopes,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkManagerCrossTenantScope,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkManagerScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
      'scopeAccesses': ?scopeAccesses,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossTenantScopes: pulumi.decodeOptionalInput(
        map['crossTenantScopes'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagerCrossTenantScope.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        NetworkManagerScope.fromMap,
      ),
      scopeAccesses: pulumi.decodeOptionalInput(
        map['scopeAccesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
