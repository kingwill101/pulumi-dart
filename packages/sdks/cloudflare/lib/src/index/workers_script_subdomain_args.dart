// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_workers_script_subdomain_workers_script_subdomain_args_doc}
/// The set of arguments for WorkersScriptSubdomain.
/// {@endtemplate}
/// {@macro pulumi_index_workers_script_subdomain_workers_script_subdomain_args_doc}
class const WorkersScriptSubdomainArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Whether the Worker should be available on the workers.dev subdomain.
  required final pulumi.Input<bool> enabled,

  /// Whether the Worker's Preview URLs should be available on the workers.dev subdomain.
  final pulumi.Input<bool?>? previewsEnabled,

  /// Name of the script.
  required final pulumi.Input<String> scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'enabled': enabled,
      'previewsEnabled': ?previewsEnabled,
      'scriptName': scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      previewsEnabled: pulumi.decodeOptionalInput(
        map['previewsEnabled'],
        pulumi.decodeBool,
      ),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
    );
  }
}
