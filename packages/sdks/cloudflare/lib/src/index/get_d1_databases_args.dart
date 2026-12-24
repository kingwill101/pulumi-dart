// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_d1_databases_get_d1_databases_args_doc}
/// Arguments for getD1Databases.
/// {@endtemplate}
/// {@macro pulumi_index_get_d1_databases_get_d1_databases_args_doc}
class const GetD1DatabasesArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  final pulumi.Input<List<String>?>? fields,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// a database name to search for.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'fields': ?fields,
      'maxItems': ?maxItems,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
