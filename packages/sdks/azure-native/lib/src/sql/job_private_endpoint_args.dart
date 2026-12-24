// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_job_private_endpoint_args_doc}
/// The set of arguments for JobPrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_sql_job_private_endpoint_args_doc}
class const JobPrivateEndpointArgs({
  /// The name of the job agent.
  required final pulumi.Input<String> jobAgentName,

  /// The name of the private endpoint.
  final pulumi.Input<String?>? privateEndpointName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// ARM resource id of the server the private endpoint will target.
  required final pulumi.Input<String> targetServerAzureResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobAgentName': jobAgentName,
      'privateEndpointName': ?privateEndpointName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'targetServerAzureResourceId': targetServerAzureResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobAgentName: pulumi.decodeInput(
        map['jobAgentName'],
        pulumi.decodeString,
      ),
      privateEndpointName: pulumi.decodeOptionalInput(
        map['privateEndpointName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      targetServerAzureResourceId: pulumi.decodeInput(
        map['targetServerAzureResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
