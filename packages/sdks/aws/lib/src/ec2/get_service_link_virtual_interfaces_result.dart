// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_link_virtual_interfaces_filter.dart';

/// Result data returned by getServiceLinkVirtualInterfaces.
class const GetServiceLinkVirtualInterfacesResult({
  final List<GetServiceLinkVirtualInterfacesFilter>? filters,

  /// List of EC2 Service Link Virtual Interface identifiers.
  final List<String>? ids,
  final String? region,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceLinkVirtualInterfacesFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ids': ?ids,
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
          GetServiceLinkVirtualInterfacesFilter.fromMap,
        ),
      ),
      ids: pulumi.decodeOptional(
        map['ids'],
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
