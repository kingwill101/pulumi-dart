// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_script_filter.dart';

/// Result data returned by getWorkersScript.
class const GetWorkersScriptResult({
  /// Identifier.
  final String? accountId,
  final GetWorkersScriptFilter? filter,

  /// Name of the script.
  final String? id,

  /// The script of a Worker in service worker syntax.
  final String? script,

  /// Name of the script.
  final String? scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'script': ?script,
      'scriptName': ?scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetWorkersScriptFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      script: pulumi.decodeOptional(map['script'], pulumi.decodeString),
      scriptName: pulumi.decodeOptional(map['scriptName'], pulumi.decodeString),
    );
  }
}
