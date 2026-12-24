// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearningservices_get_connection_rai_policy_args_doc}
/// Arguments for getConnectionRaiPolicy.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_get_connection_rai_policy_args_doc}
class const GetConnectionRaiPolicyArgs({
  /// Friendly name of the workspace connection
  required final pulumi.Input<String> connectionName,

  /// Name of the Rai Policy.
  required final pulumi.Input<String> raiPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'raiPolicyName': raiPolicyName,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      raiPolicyName: pulumi.decodeInput(
        map['raiPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
