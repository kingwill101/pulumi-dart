// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_d1_databases_result.dart';

/// Result data returned by getD1Databases.
class GetD1DatabasesInvokeResult {
  /// Account identifier tag.
  final String? accountId;
  /// Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  final List<String>? fields;
  /// Max items to fetch, default: 1000
  final int? maxItems;
  /// a database name to search for.
  final String? name;
  /// The items returned by the data source
  final List<GetD1DatabasesResult>? results;

  /// Creates a new [GetD1DatabasesInvokeResult].
  /// [accountId] Account identifier tag.
  /// [fields] Comma-separated list of fields to include for each database. When omitted, every field except `recommendationCount` is returned.
  /// [maxItems] Max items to fetch, default: 1000
  /// [name] a database name to search for.
  /// [results] The items returned by the data source
  const GetD1DatabasesInvokeResult({
    this.accountId,
    this.fields,
    this.maxItems,
    this.name,
    this.results,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'fields': ?fields,
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?(() { final guardedValue = results; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetD1DatabasesResult, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
    };
  }

  factory GetD1DatabasesInvokeResult.fromMap(Map<String, dynamic> map) {
    return GetD1DatabasesInvokeResult(
      accountId: (() { final guardedValue = map['accountId']; if (guardedValue == null) return null; return guardedValue as String; })(),
      fields: (() { final guardedValue = map['fields']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      maxItems: (() { final guardedValue = map['maxItems']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return guardedValue as String; })(),
      results: (() { final guardedValue = map['results']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetD1DatabasesResult>(guardedValue, (value) => GetD1DatabasesResult.fromMap((value as Map).cast<String, dynamic>())); })(),
    );
  }
}
