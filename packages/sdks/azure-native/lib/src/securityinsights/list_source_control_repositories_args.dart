// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_list_source_control_repositories_args_doc}
/// Arguments for listSourceControlRepositories.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_list_source_control_repositories_args_doc}
class const ListSourceControlRepositoriesArgs({
  /// OAuth ClientId. Required when `kind` is `OAuth`
  final pulumi.Input<String?>? clientId,

  /// OAuth Code. Required when `kind` is `OAuth`
  final pulumi.Input<String?>? code,

  /// Application installation ID. Required when `kind` is `App`. Supported by `GitHub` only.
  final pulumi.Input<String?>? installationId,

  /// The kind of repository access credentials
  required final pulumi.Input<dynamic> kind,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// OAuth State. Required when `kind` is `OAuth`
  final pulumi.Input<String?>? state,

  /// Personal Access Token. Required when `kind` is `PAT`
  final pulumi.Input<String?>? token,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'code': ?code,
      'installationId': ?installationId,
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'state': ?state,
      'token': ?token,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      installationId: pulumi.decodeOptionalInput(
        map['installationId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
