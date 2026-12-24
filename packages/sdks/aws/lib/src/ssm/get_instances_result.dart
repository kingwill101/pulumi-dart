// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instances_filter.dart';

/// Result data returned by getInstances.
class const GetInstancesResult({
  final List<GetInstancesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of instance IDs of the matched SSM managed instances.
  final List<String>? ids,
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
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
