// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_endpoint_groups_network_endpoint_group.dart';

/// Result data returned by getNetworkEndpointGroups.
class const GetNetworkEndpointGroupsResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of all retrieved Network Endpoint Groups. For list of the attributes, see
  /// the `gcp.compute.NetworkEndpointGroup` data source.
  final List<GetNetworkEndpointGroupsNetworkEndpointGroup>?
  networkEndpointGroups,
  final String? project,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'networkEndpointGroups': ?switch (networkEndpointGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkEndpointGroupsNetworkEndpointGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      networkEndpointGroups: pulumi.decodeOptional(
        map['networkEndpointGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkEndpointGroupsNetworkEndpointGroup.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
