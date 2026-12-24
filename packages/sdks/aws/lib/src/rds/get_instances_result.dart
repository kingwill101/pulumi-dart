// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instances_filter.dart';

/// Result data returned by getInstances.
class const GetInstancesResult({
  final List<GetInstancesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARNs of the matched RDS instances.
  final List<String>? instanceArns,

  /// Identifiers of the matched RDS instances.
  final List<String>? instanceIdentifiers,
  final String? region,
  final Map<String, String>? tags,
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
      'instanceArns': ?instanceArns,
      'instanceIdentifiers': ?instanceIdentifiers,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetInstancesFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceArns: pulumi.decodeOptional(
        map['instanceArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceIdentifiers: pulumi.decodeOptional(
        map['instanceIdentifiers'],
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
