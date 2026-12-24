// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_group_item_response.dart';
import 'hub_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnectivityConfiguration.
class const GetConnectivityConfigurationResult({
  /// Groups for configuration
  final List<ConnectivityGroupItemResponse>? appliesToGroups,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Connectivity topology type.
  final String? connectivityTopology,

  /// Flag if need to remove current existing peerings.
  final String? deleteExistingPeering,

  /// A description of the connectivity configuration.
  final String? description,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// List of hubItems
  final List<HubResponse>? hubs,

  /// Resource ID.
  final String? id,

  /// Flag if global mesh is supported.
  final String? isGlobal,

  /// Resource name.
  final String? name,

  /// The provisioning state of the connectivity configuration resource.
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
      'appliesToGroups': ?switch (appliesToGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ConnectivityGroupItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'connectivityTopology': ?connectivityTopology,
      'deleteExistingPeering': ?deleteExistingPeering,
      'description': ?description,
      'etag': ?etag,
      'hubs': ?switch (hubs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<HubResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'isGlobal': ?isGlobal,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToGroups: pulumi.decodeOptional(
        map['appliesToGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectivityGroupItemResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectivityTopology: pulumi.decodeOptional(
        map['connectivityTopology'],
        pulumi.decodeString,
      ),
      deleteExistingPeering: pulumi.decodeOptional(
        map['deleteExistingPeering'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hubs: pulumi.decodeOptional(
        map['hubs'],
        (value) => pulumi.decodeObjectList(value, HubResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isGlobal: pulumi.decodeOptional(map['isGlobal'], pulumi.decodeString),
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
