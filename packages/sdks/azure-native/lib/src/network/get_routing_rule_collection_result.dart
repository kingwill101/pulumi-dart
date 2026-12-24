// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_manager_routing_group_item_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRoutingRuleCollection.
class const GetRoutingRuleCollectionResult({
  /// Groups for configuration
  final List<NetworkManagerRoutingGroupItemResponse>? appliesTo,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A description of the routing rule collection.
  final String? description,

  /// Determines whether BGP route propagation is enabled. Defaults to true.
  final String? disableBgpRoutePropagation,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Unique identifier for this resource.
  final String? resourceGuid,

  /// The system metadata related to this resource.
  final SystemDataResponse? systemData,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesTo': ?switch (appliesTo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkManagerRoutingGroupItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'disableBgpRoutePropagation': ?disableBgpRoutePropagation,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesTo: pulumi.decodeOptional(
        map['appliesTo'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkManagerRoutingGroupItemResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disableBgpRoutePropagation: pulumi.decodeOptional(
        map['disableBgpRoutePropagation'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
