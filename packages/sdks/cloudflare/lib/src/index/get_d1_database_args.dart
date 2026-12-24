// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_d1_database_filter.dart';

/// {@template pulumi_index_get_d1_database_get_d1_database_args_doc}
/// Arguments for getD1Database.
/// {@endtemplate}
/// {@macro pulumi_index_get_d1_database_get_d1_database_args_doc}
class const GetD1DatabaseArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// D1 database identifier (UUID).
  final pulumi.Input<String?>? databaseId,

  /// Comma-separated list of fields to include in the response. When omitted,
  /// all fields are returned.
  final pulumi.Input<List<String>?>? fields,
  final pulumi.Input<GetD1DatabaseFilter?>? filter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'databaseId': ?databaseId,
      'fields': ?fields,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetD1DatabaseFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetD1DatabaseFilter.fromMap,
      ),
    );
  }
}
