// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_workers_deployment_get_workers_deployment_args_doc}
/// Arguments for getWorkersDeployment.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_deployment_get_workers_deployment_args_doc}
class const GetWorkersDeploymentArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> deploymentId,

  /// Name of the script.
  required final pulumi.Input<String> scriptName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'deploymentId': deploymentId,
      'scriptName': scriptName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      deploymentId: pulumi.decodeInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
    );
  }
}
