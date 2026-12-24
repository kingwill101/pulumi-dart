// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_envgroup_attachment_args_doc}
/// The set of arguments for EnvgroupAttachment.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_envgroup_attachment_args_doc}
class const EnvgroupAttachmentArgs({
  required final pulumi.Input<String> envgroupId,

  /// ID of the attached environment.
  required final pulumi.Input<String> environment,

  /// ID of the environment group attachment.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envgroupId': envgroupId,
      'environment': environment,
      'name': ?name,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envgroupId: pulumi.decodeInput(map['envgroupId'], pulumi.decodeString),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
