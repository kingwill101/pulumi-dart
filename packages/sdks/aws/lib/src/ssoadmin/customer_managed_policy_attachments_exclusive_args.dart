// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_managed_policy_attachments_exclusive_customer_managed_policy_reference.dart';
import 'customer_managed_policy_attachments_exclusive_timeouts.dart';

/// {@template pulumi_ssoadmin_customer_managed_policy_attachments_exclusive_customer_managed_policy_attachments_exclusive_args_doc}
/// The set of arguments for CustomerManagedPolicyAttachmentsExclusive.
/// {@endtemplate}
/// {@macro pulumi_ssoadmin_customer_managed_policy_attachments_exclusive_customer_managed_policy_attachments_exclusive_args_doc}
class const CustomerManagedPolicyAttachmentsExclusiveArgs({
  /// Specifies the names and paths of the customer managed policies to attach. See Customer Managed Policy Reference below.
  final pulumi.Input<
    List<
      CustomerManagedPolicyAttachmentsExclusiveCustomerManagedPolicyReference
    >?
  >?
  customerManagedPolicyReferences,

  /// ARN of the SSO Instance.
  required final pulumi.Input<String> instanceArn,

  /// ARN of the Permission Set.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> permissionSetArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<CustomerManagedPolicyAttachmentsExclusiveTimeouts?>?
  timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedPolicyReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CustomerManagedPolicyAttachmentsExclusiveCustomerManagedPolicyReference
            >,
            List<Map<String, dynamic>>
          >(
            customerManagedPolicyReferences,
            (value) =>
                pulumi.Input.encodeList<
                  CustomerManagedPolicyAttachmentsExclusiveCustomerManagedPolicyReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceArn': instanceArn,
      'permissionSetArn': permissionSetArn,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CustomerManagedPolicyAttachmentsExclusiveTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedPolicyReferences: pulumi.decodeOptionalInput(
        map['customerManagedPolicyReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomerManagedPolicyAttachmentsExclusiveCustomerManagedPolicyReference
              .fromMap,
        ),
      ),
      instanceArn: pulumi.decodeInput(map['instanceArn'], pulumi.decodeString),
      permissionSetArn: pulumi.decodeInput(
        map['permissionSetArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CustomerManagedPolicyAttachmentsExclusiveTimeouts.fromMap,
      ),
    );
  }
}
