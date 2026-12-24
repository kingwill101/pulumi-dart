// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AiLogicPromptTemplateLock resources.
class const AiLogicPromptTemplateLockState({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The location of the prompt template.
  final pulumi.Input<String?>? location,

  /// Indicates if the prompt template is currently locked.
  /// This is verified against the server-side PromptTemplate resource.
  final pulumi.Input<bool?>? locked,

  /// The resource name of the prompt template.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// For the `global` location only. If true, the modifyLock operation will
  /// apply to the global region only. Otherwise, the operation will also
  /// propagate to all applicable regions.
  final pulumi.Input<bool?>? regionalPropagationDisabled,

  /// The ID of the prompt template.
  final pulumi.Input<String?>? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'location': ?location,
      'locked': ?locked,
      'name': ?name,
      'project': ?project,
      'regionalPropagationDisabled': ?regionalPropagationDisabled,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regionalPropagationDisabled: pulumi.decodeOptionalInput(
        map['regionalPropagationDisabled'],
        pulumi.decodeBool,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
    );
  }
}
