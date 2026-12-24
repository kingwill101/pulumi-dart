// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_grafana_workspace_service_account_token_workspace_service_account_token_args_doc}
/// The set of arguments for WorkspaceServiceAccountToken.
/// {@endtemplate}
/// {@macro pulumi_grafana_workspace_service_account_token_workspace_service_account_token_args_doc}
class const WorkspaceServiceAccountTokenArgs({
  /// Name for the token to create. The name must be unique within the workspace.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Sets how long the token will be valid, in seconds. You can set the time up to 30 days in the future.
  required final pulumi.Input<int> secondsToLive,

  /// ID of the service account for which to create a token.
  required final pulumi.Input<String> serviceAccountId,

  /// Grafana workspace with which the service account token is associated.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'secondsToLive': secondsToLive,
      'serviceAccountId': serviceAccountId,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secondsToLive: pulumi.decodeInput(map['secondsToLive'], pulumi.decodeInt),
      serviceAccountId: pulumi.decodeInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
