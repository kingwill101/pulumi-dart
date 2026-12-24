// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_workers_script_subdomain_get_workers_script_subdomain_args_doc}
/// Arguments for getWorkersScriptSubdomain.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_script_subdomain_get_workers_script_subdomain_args_doc}
class const GetWorkersScriptSubdomainArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Name of the script.
  required final pulumi.Input<String> scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'scriptName': scriptName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
    );
  }
}
