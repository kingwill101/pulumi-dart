// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspaceServiceAccount resources.
class const WorkspaceServiceAccountState({
  /// Permission level to use for this service account. For more information about the roles and the permissions each has, see the [User roles](https://docs.aws.amazon.com/grafana/latest/userguide/Grafana-user-roles.html) documentation.
  final pulumi.Input<String?>? grafanaRole,

  /// Name for the service account. The name must be unique within the workspace, as it determines the ID associated with the service account.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the service account in the given Grafana workspace
  final pulumi.Input<String?>? serviceAccountId,

  /// Grafana workspace with which the service account is associated.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grafanaRole': ?grafanaRole,
      'name': ?name,
      'region': ?region,
      'serviceAccountId': ?serviceAccountId,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grafanaRole: pulumi.decodeOptionalInput(
        map['grafanaRole'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
