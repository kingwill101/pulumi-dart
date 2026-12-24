// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_script_filter.dart';

/// {@template pulumi_index_get_workers_script_get_workers_script_args_doc}
/// Arguments for getWorkersScript.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_script_get_workers_script_args_doc}
class const GetWorkersScriptArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetWorkersScriptFilter?>? filter,

  /// Name of the script.
  final pulumi.Input<String?>? scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetWorkersScriptFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'scriptName': ?scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetWorkersScriptFilter.fromMap,
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
    );
  }
}
