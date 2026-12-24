// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_d1_databases_result.dart';

/// Result data returned by getD1Databases.
class const GetD1DatabasesInvokeResult({
  /// Account identifier tag.
  final String? accountId,

  /// Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  final List<String>? fields,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// a database name to search for.
  final String? name,

  /// The items returned by the data source
  final List<GetD1DatabasesResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'fields': ?fields,
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetD1DatabasesResult, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      fields: pulumi.decodeOptional(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(value, GetD1DatabasesResult.fromMap),
      ),
    );
  }
}
