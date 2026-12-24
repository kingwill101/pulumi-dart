// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permissions_boundary_attachment_permissions_boundary.dart';

/// Input properties used for looking up and filtering PermissionsBoundaryAttachment resources.
class const PermissionsBoundaryAttachmentState({
  /// ARN of the SSO Instance under which the operation will be executed.
  final pulumi.Input<String?>? instanceArn,

  /// ARN of the Permission Set.
  final pulumi.Input<String?>? permissionSetArn,

  /// The permissions boundary policy. See below.
  final pulumi.Input<PermissionsBoundaryAttachmentPermissionsBoundary?>?
  permissionsBoundary,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceArn': ?instanceArn,
      'permissionSetArn': ?permissionSetArn,
      'permissionsBoundary':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsBoundaryAttachmentPermissionsBoundary,
            Map<String, dynamic>
          >(permissionsBoundary, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceArn: pulumi.decodeOptionalInput(
        map['instanceArn'],
        pulumi.decodeString,
      ),
      permissionSetArn: pulumi.decodeOptionalInput(
        map['permissionSetArn'],
        pulumi.decodeString,
      ),
      permissionsBoundary: pulumi.decodeOptionalObjectInput(
        map['permissionsBoundary'],
        PermissionsBoundaryAttachmentPermissionsBoundary.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
