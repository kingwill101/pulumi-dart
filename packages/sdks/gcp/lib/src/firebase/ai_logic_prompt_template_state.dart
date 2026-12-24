// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AiLogicPromptTemplate resources.
class const AiLogicPromptTemplateState({
  /// Timestamp when the PromptTemplate was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the PromptTemplate.
  final pulumi.Input<String?>? displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Indicates if the PromptTemplate has been locked for mutations.  It is
  /// strongly recommended that PromptTemplates used in production Apps be
  /// locked to avoid accidental distruption to live apps.
  /// To modify a PromptTemplate that has been locked, a call to ModifyLock with
  /// lock=false is required first.
  final pulumi.Input<bool?>? locked,

  /// The model name parsed from the template_string.
  final pulumi.Input<String?>? model,

  /// Identifier. The resource name of the PromptTemplate.
  /// Format:
  /// projects/{project}/locations/{location}/templates/{prompt_template}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// For the `global` location only. If true, the write operation (create,
  /// update, or delete) will apply to the global region only. Otherwise, the
  /// operation will also propagate to all applicable regions.
  final pulumi.Input<bool?>? regionalPropagationDisabled,

  /// Timestamp when the PromptTemplate state was last changed.
  final pulumi.Input<String?>? stateChangeTime,

  /// The unique ID of the PromptTemplate, which is the final component of the
  /// PromptTemplate's resource name.
  final pulumi.Input<String?>? templateId,

  /// The [Dotprompt](https://google.github.io/dotprompt/getting-started) raw template string.
  final pulumi.Input<String?>? templateString,

  /// Timestamp when the PromptTemplate was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'location': ?location,
      'locked': ?locked,
      'model': ?model,
      'name': ?name,
      'project': ?project,
      'regionalPropagationDisabled': ?regionalPropagationDisabled,
      'stateChangeTime': ?stateChangeTime,
      'templateId': ?templateId,
      'templateString': ?templateString,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regionalPropagationDisabled: pulumi.decodeOptionalInput(
        map['regionalPropagationDisabled'],
        pulumi.decodeBool,
      ),
      stateChangeTime: pulumi.decodeOptionalInput(
        map['stateChangeTime'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      templateString: pulumi.decodeOptionalInput(
        map['templateString'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
