// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_local_gateway_virtual_interface_group_filter.dart';

/// Result data returned by getLocalGatewayVirtualInterfaceGroup.
class const GetLocalGatewayVirtualInterfaceGroupResult({
  final List<GetLocalGatewayVirtualInterfaceGroupFilter>? filters,
  final String? id,
  final String? localGatewayId,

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
            GetLocalGatewayVirtualInterfaceGroupFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'localGatewayId': ?localGatewayId,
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
          GetLocalGatewayVirtualInterfaceGroupFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localGatewayId: pulumi.decodeOptional(
        map['localGatewayId'],
        pulumi.decodeString,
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
