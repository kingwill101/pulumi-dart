// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ami_ids_filter.dart';

/// Result data returned by getAmiIds.
class const GetAmiIdsResult({
  final List<String>? executableUsers,
  final List<GetAmiIdsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of AMI IDs, sorted by creation time according to `sortAscending`.
  final List<String>? ids,
  final bool? includeDeprecated,
  final String? nameRegex,
  final List<String>? owners,
  final String? region,
  final bool? sortAscending,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executableUsers': ?executableUsers,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAmiIdsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ids': ?ids,
      'includeDeprecated': ?includeDeprecated,
      'nameRegex': ?nameRegex,
      'owners': ?owners,
      'region': ?region,
      'sortAscending': ?sortAscending,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executableUsers: pulumi.decodeOptional(
        map['executableUsers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetAmiIdsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeDeprecated: pulumi.decodeOptional(
        map['includeDeprecated'],
        pulumi.decodeBool,
      ),
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      owners: pulumi.decodeOptional(
        map['owners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sortAscending: pulumi.decodeOptional(
        map['sortAscending'],
        pulumi.decodeBool,
      ),
    );
  }
}
