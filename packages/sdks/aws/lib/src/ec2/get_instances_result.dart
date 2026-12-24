// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instances_filter.dart';

/// Result data returned by getInstances.
class const GetInstancesResult({
  final List<GetInstancesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// IDs of instances found through the filter
  final List<String>? ids,
  final List<String>? instanceStateNames,
  final Map<String, String>? instanceTags,

  /// IPv6 addresses of instances found through the filter
  final List<String>? ipv6Addresses,

  /// Private IP addresses of instances found through the filter
  final List<String>? privateIps,

  /// Public IP addresses of instances found through the filter
  final List<String>? publicIps,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstancesFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ids': ?ids,
      'instanceStateNames': ?instanceStateNames,
      'instanceTags': ?instanceTags,
      'ipv6Addresses': ?ipv6Addresses,
      'privateIps': ?privateIps,
      'publicIps': ?publicIps,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetInstancesFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceStateNames: pulumi.decodeOptional(
        map['instanceStateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceTags: pulumi.decodeOptional(
        map['instanceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ipv6Addresses: pulumi.decodeOptional(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateIps: pulumi.decodeOptional(
        map['privateIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIps: pulumi.decodeOptional(
        map['publicIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
