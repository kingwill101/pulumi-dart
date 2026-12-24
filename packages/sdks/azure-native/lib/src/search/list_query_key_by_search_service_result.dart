// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_key_response.dart';

/// Result data returned by listQueryKeyBySearchService.
class const ListQueryKeyBySearchServiceResult({
  /// Request URL that can be used to query next page of query keys. Returned when the total number of requested query keys exceed maximum page size.
  final String? nextLink,

  /// The query keys for the Azure AI Search service.
  final List<QueryKeyResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<QueryKeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, QueryKeyResponse.fromMap),
      ),
    );
  }
}
