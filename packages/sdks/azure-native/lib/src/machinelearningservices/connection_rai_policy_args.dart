// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_policy_properties.dart';

/// {@template pulumi_machinelearningservices_connection_rai_policy_args_doc}
/// The set of arguments for ConnectionRaiPolicy.
/// {@endtemplate}
/// {@macro pulumi_machinelearningservices_connection_rai_policy_args_doc}
class const ConnectionRaiPolicyArgs({
  /// Friendly name of the workspace connection
  required final pulumi.Input<String> connectionName,

  /// Azure OpenAI Content Filters properties.
  required final pulumi.Input<RaiPolicyProperties> properties,

  /// Api version used by proxy call
  final pulumi.Input<String?>? proxyApiVersion,

  /// Name of the Rai Policy.
  final pulumi.Input<String?>? raiPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Azure Machine Learning Workspace Name
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': connectionName,
      'properties':
          pulumi.Input.mapInputValue<RaiPolicyProperties, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'proxyApiVersion': ?proxyApiVersion,
      'raiPolicyName': ?raiPolicyName,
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
      properties: pulumi.decodeObjectInput(
        map['properties'],
        RaiPolicyProperties.fromMap,
      ),
      proxyApiVersion: pulumi.decodeOptionalInput(
        map['proxyApiVersion'],
        pulumi.decodeString,
      ),
      raiPolicyName: pulumi.decodeOptionalInput(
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
