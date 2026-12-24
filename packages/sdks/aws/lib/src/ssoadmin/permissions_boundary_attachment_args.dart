// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permissions_boundary_attachment_permissions_boundary.dart';

/// {@template pulumi_ssoadmin_permissions_boundary_attachment_permissions_boundary_attachment_args_doc}
/// The set of arguments for PermissionsBoundaryAttachment.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_permissions_boundary_attachment_permissions_boundary_attachment_args_doc}
class const PermissionsBoundaryAttachmentArgs({
  /// ARN of the SSO Instance under which the operation will be executed.
  required final pulumi.Input<String> instanceArn,

  /// ARN of the Permission Set.
  required final pulumi.Input<String> permissionSetArn,

  /// The permissions boundary policy. See below.
  required final pulumi.Input<PermissionsBoundaryAttachmentPermissionsBoundary>
  permissionsBoundary,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceArn': instanceArn,
      'permissionSetArn': permissionSetArn,
      'permissionsBoundary':
          pulumi.Input.mapInputValue<
            PermissionsBoundaryAttachmentPermissionsBoundary,
            Map<String, dynamic>
          >(permissionsBoundary, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      permissionSetArn: pulumi.decodeInput(
        map['permissionSetArn'],
        pulumi.decodeString,
      ),
      permissionsBoundary: pulumi.decodeObjectInput(
        map['permissionsBoundary'],
        PermissionsBoundaryAttachmentPermissionsBoundary.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
