// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_job_credential_args_doc}
/// The set of arguments for JobCredential.
/// {@endtemplate}
/// {@macro pulumi_sql_job_credential_args_doc}
class const JobCredentialArgs({
  /// The name of the credential.
  final pulumi.Input<String?>? credentialName,

  /// The name of the job agent.
  required final pulumi.Input<String> jobAgentName,

  /// The credential password.
  required final pulumi.Input<String> password,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The credential user name.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialName': ?credentialName,
      'jobAgentName': jobAgentName,
      'password': password,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialName: pulumi.decodeOptionalInput(
        map['credentialName'],
        pulumi.decodeString,
      ),
      jobAgentName: pulumi.decodeInput(
        map['jobAgentName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
