// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ami_ids_filter.dart';

/// Result data returned by getAmiIds.
class const GetAmiIdsResult({
  /// List of the Auto Scaling groups ARNs in the current region.
  final List<String>? arns,
  final List<GetAmiIdsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<String>? names,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAmiIdsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'names': ?names,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetAmiIdsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
