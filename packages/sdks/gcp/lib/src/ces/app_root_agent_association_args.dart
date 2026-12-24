// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ces_app_root_agent_association_app_root_agent_association_args_doc}
/// The set of arguments for AppRootAgentAssociation.
/// {@endtemplate}
/// {@macro pulumi_ces_app_root_agent_association_app_root_agent_association_args_doc}
class const AppRootAgentAssociationArgs({
  /// The ID or fully qualified resource name of the agent to associate as the
  /// root agent of the app.
  required final pulumi.Input<String> agentId,

  /// The ID of the App. Used to construct the app resource name.
  required final pulumi.Input<String> appId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The location of the App.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'appId': appId,
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
