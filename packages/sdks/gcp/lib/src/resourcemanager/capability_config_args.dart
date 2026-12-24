// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resourcemanager_capability_config_capability_config_args_doc}
/// The set of arguments for CapabilityConfig.
/// {@endtemplate}
/// {@macro pulumi_resourcemanager_capability_config_capability_config_args_doc}
class const CapabilityConfigArgs({
  /// The list of Boundaries associated with this capability config.
  /// Format: `organizations/{organization}/boundaries/{boundary}` or `folders/{folder}/boundaries/{boundary}`.
  /// Boundaries must share the capability config's parent, and cannot be specified for project-scoped capability configs.
  final pulumi.Input<List<String>?>? boundaries,

  /// User-specified identifier of the capability config. Must be 6 to 30 characters,
  /// and contain only lowercase letters, numbers, and hyphens.
  required final pulumi.Input<String> capabilityConfigId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-defined name for the capability config. Must be between 4 and 30 characters.
  final pulumi.Input<String?>? displayName,

  /// The management project for the capability config. If unspecified, a project will be created automatically.
  /// Must be specified for project-scoped capability config.
  /// Format: `projects/{project_number}`.
  final pulumi.Input<String?>? managementProject,

  /// The parent resource in which to create the capability config.
  /// Format: `folders/{folder_id}`, `organizations/{organization_id}`, or `projects/{project_number}`.
  required final pulumi.Input<String> parent,

  /// The capabilities enabled for the resource and its sub-tree.
  /// Possible values: "AGENT_MANAGEMENT".
  required final pulumi.Input<List<String>> types,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boundaries': ?boundaries,
      'capabilityConfigId': capabilityConfigId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'managementProject': ?managementProject,
      'parent': parent,
      'types': types,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boundaries: pulumi.decodeOptionalInput(
        map['boundaries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capabilityConfigId: pulumi.decodeInput(
        map['capabilityConfigId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      managementProject: pulumi.decodeOptionalInput(
        map['managementProject'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      types: pulumi.decodeInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
