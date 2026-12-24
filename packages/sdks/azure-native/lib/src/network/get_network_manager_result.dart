// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_properties_response_network_manager_scopes.dart';
import 'system_data_response.dart';

/// Result data returned by getNetworkManager.
class const GetNetworkManagerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A description of the network manager.
  final String? description,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// Scope Access.
  final List<String>? networkManagerScopeAccesses,

  /// Scope of Network Manager.
  final NetworkManagerPropertiesResponseNetworkManagerScopes?
  networkManagerScopes,

  /// The provisioning state of the network manager resource.
  final String? provisioningState,

  /// Unique identifier for this resource.
  final String? resourceGuid,

  /// The system metadata related to this resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkManagerScopeAccesses': ?networkManagerScopeAccesses,
      'networkManagerScopes': ?networkManagerScopes?.toMap(),
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkManagerScopeAccesses: pulumi.decodeOptional(
        map['networkManagerScopeAccesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkManagerScopes: pulumi.decodeNullableObject(
        map['networkManagerScopes'],
        NetworkManagerPropertiesResponseNetworkManagerScopes.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
