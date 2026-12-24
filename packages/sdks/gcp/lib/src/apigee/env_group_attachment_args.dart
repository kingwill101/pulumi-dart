// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_env_group_attachment_env_group_attachment_args_doc}
/// The set of arguments for EnvGroupAttachment.
/// {@endtemplate}
/// {@macro pulumi_apigee_env_group_attachment_env_group_attachment_args_doc}
class const EnvGroupAttachmentArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The Apigee environment group associated with the Apigee environment,
  /// in the format `organizations/{{org_name}}/envgroups/{{envgroup_name}}`.
  required final pulumi.Input<String> envgroupId,

  /// The resource ID of the environment.
  required final pulumi.Input<String> environment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'envgroupId': envgroupId,
      'environment': environment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      envgroupId: pulumi.decodeInput(map['envgroupId'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
    );
  }
}
