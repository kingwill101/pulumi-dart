// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_managed_policy_attachment_customer_managed_policy_reference.dart';

/// {@template pulumi_ssoadmin_customer_managed_policy_attachment_customer_managed_policy_attachment_args_doc}
/// The set of arguments for CustomerManagedPolicyAttachment.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_customer_managed_policy_attachment_customer_managed_policy_attachment_args_doc}
class const CustomerManagedPolicyAttachmentArgs({
  /// Specifies the name and path of a customer managed policy. See below.
  required final pulumi.Input<
    CustomerManagedPolicyAttachmentCustomerManagedPolicyReference
  >
  customerManagedPolicyReference,

  /// ARN of the SSO Instance under which the operation will be executed.
  required final pulumi.Input<String> instanceArn,

  /// ARN of the Permission Set.
  required final pulumi.Input<String> permissionSetArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedPolicyReference':
          pulumi.Input.mapInputValue<
            CustomerManagedPolicyAttachmentCustomerManagedPolicyReference,
            Map<String, dynamic>
          >(customerManagedPolicyReference, (value) => value.toMap()),
      'instanceArn': instanceArn,
      'permissionSetArn': permissionSetArn,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedPolicyReference: pulumi.decodeObjectInput(
        map['customerManagedPolicyReference'],
        CustomerManagedPolicyAttachmentCustomerManagedPolicyReference.fromMap,
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      permissionSetArn: pulumi.decodeInput(
        map['permissionSetArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
