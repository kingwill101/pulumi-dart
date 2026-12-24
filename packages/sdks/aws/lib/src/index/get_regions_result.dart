// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regions_filter.dart';

/// Result data returned by getRegions.
class const GetRegionsResult({
  final bool? allRegions,
  final List<GetRegionsFilter>? filters,

  /// (**Deprecated**) Identifier of the current partition (e.g., `aws` in AWS Commercial, `aws-cn` in AWS China).
  final String? id,

  /// Names of regions that meets the criteria.
  final List<String>? names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allRegions': ?allRegions,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRegionsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'names': ?names,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allRegions: pulumi.decodeOptional(map['allRegions'], pulumi.decodeBool),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetRegionsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
