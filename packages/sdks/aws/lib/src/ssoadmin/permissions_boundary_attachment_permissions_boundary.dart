// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permissions_boundary_attachment_permissions_boundary_customer_managed_policy_reference.dart';

class const PermissionsBoundaryAttachmentPermissionsBoundary({
  /// Specifies the name and path of a customer managed policy. See below.
  final pulumi.Input<
    PermissionsBoundaryAttachmentPermissionsBoundaryCustomerManagedPolicyReference?
  >?
  customerManagedPolicyReference,

  /// AWS-managed IAM policy ARN to use as the permissions boundary.
  final pulumi.Input<String?>? managedPolicyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedPolicyReference':
          ?pulumi.Input.mapOptionalInputValue<
            PermissionsBoundaryAttachmentPermissionsBoundaryCustomerManagedPolicyReference,
            Map<String, dynamic>
          >(customerManagedPolicyReference, (value) => value.toMap()),
      'managedPolicyArn': ?managedPolicyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedPolicyReference: pulumi.decodeOptionalObjectInput(
        map['customerManagedPolicyReference'],
        PermissionsBoundaryAttachmentPermissionsBoundaryCustomerManagedPolicyReference
            .fromMap,
      ),
      managedPolicyArn: pulumi.decodeOptionalInput(
        map['managedPolicyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
