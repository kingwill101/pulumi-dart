// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_grafana_workspace_service_account_workspace_service_account_args_doc}
/// The set of arguments for WorkspaceServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_grafana_workspace_service_account_workspace_service_account_args_doc}
class const WorkspaceServiceAccountArgs({
  /// Permission level to use for this service account. For more information about the roles and the permissions each has, see the [User roles](https://docs.aws.amazon.com/grafana/latest/userguide/Grafana-user-roles.html) documentation.
  required final pulumi.Input<String> grafanaRole,

  /// Name for the service account. The name must be unique within the workspace, as it determines the ID associated with the service account.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Grafana workspace with which the service account is associated.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grafanaRole': grafanaRole,
      'name': ?name,
      'region': ?region,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grafanaRole: pulumi.decodeInput(map['grafanaRole'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
