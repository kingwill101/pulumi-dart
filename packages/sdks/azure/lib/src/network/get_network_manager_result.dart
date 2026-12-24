// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_manager_cross_tenant_scope.dart';
import 'get_network_manager_scope.dart';

/// Result data returned by getNetworkManager.
class const GetNetworkManagerResult({
  /// One or more `crossTenantScopes` blocks as defined below.
  final List<GetNetworkManagerCrossTenantScope>? crossTenantScopes,

  /// A description of the Network Manager.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Network Manager exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A list of configuration deployment type configured on the Network Manager.
  final List<String>? scopeAccesses,

  /// A `scope` block as defined below.
  final List<GetNetworkManagerScope>? scopes,

  /// A mapping of tags assigned to the Network Manager.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossTenantScopes': ?switch (crossTenantScopes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkManagerCrossTenantScope,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'scopeAccesses': ?scopeAccesses,
      'scopes': ?switch (scopes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetNetworkManagerScope, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossTenantScopes: pulumi.decodeOptional(
        map['crossTenantScopes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkManagerCrossTenantScope.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeAccesses: pulumi.decodeOptional(
        map['scopeAccesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) =>
            pulumi.decodeObjectList(value, GetNetworkManagerScope.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
