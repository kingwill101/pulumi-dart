// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_d1_databases_get_d1_databases_args_doc}
/// Arguments for getD1Databases.
/// {@endtemplate}
/// {@macro pulumi_index_get_d1_databases_get_d1_databases_args_doc}
class GetD1DatabasesArgs {
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId;
  /// Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  final pulumi.Input<List<String>?>? fields;
  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems;
  /// a database name to search for.
  final pulumi.Input<String?>? name;

  /// Creates a new [GetD1DatabasesArgs].
  /// [accountId] Account identifier tag.
  /// [fields] Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  /// [maxItems] Max items to fetch, default: 1000
  /// [name] a database name to search for.
  const GetD1DatabasesArgs({
    this.accountId,
    this.fields,
    this.maxItems,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'fields': ?fields,
      'maxItems': ?maxItems,
      'name': ?name,
    };
  }

  factory GetD1DatabasesArgs.fromMap(Map<String, dynamic> map) {
    return GetD1DatabasesArgs(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      fields: (() { final guardedValue = map['fields']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      maxItems: (() { final guardedValue = map['maxItems']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
