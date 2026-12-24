// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_local_gateway_virtual_interface_groups_filter.dart';

/// Result data returned by getLocalGatewayVirtualInterfaceGroups.
class const GetLocalGatewayVirtualInterfaceGroupsResult({
  final List<GetLocalGatewayVirtualInterfaceGroupsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of EC2 Local Gateway Virtual Interface Group identifiers.
  final List<String>? ids,

  /// Set of EC2 Local Gateway Virtual Interface identifiers.
  final List<String>? localGatewayVirtualInterfaceIds,
  final String? region,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetLocalGatewayVirtualInterfaceGroupsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ids': ?ids,
      'localGatewayVirtualInterfaceIds': ?localGatewayVirtualInterfaceIds,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLocalGatewayVirtualInterfaceGroupsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localGatewayVirtualInterfaceIds: pulumi.decodeOptional(
        map['localGatewayVirtualInterfaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
