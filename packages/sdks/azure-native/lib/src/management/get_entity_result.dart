// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_info_response.dart';

/// Result data returned by getEntity.
class const GetEntityResult({
  /// Total count of records that match the filter.
  final int? count,

  /// The link to the next page of items
  final String? nextLink,

  /// The EntityInfo items on this page
  final List<EntityInfoResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EntityInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptional(map['count'], pulumi.decodeInt),
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, EntityInfoResponse.fromMap),
      ),
    );
  }
}
