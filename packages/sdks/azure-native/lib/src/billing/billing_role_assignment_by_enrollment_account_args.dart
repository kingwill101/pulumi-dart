// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'billing_role_assignment_properties.dart';

/// {@template pulumi_billing_billing_role_assignment_by_enrollment_account_args_doc}
/// The set of arguments for BillingRoleAssignmentByEnrollmentAccount.
/// {@endtemplate}
/// {@macro pulumi_billing_billing_role_assignment_by_enrollment_account_args_doc}
class const BillingRoleAssignmentByEnrollmentAccountArgs({
  /// The ID that uniquely identifies a billing account.
  required final pulumi.Input<String> billingAccountName,

  /// The ID that uniquely identifies a role assignment.
  final pulumi.Input<String?>? billingRoleAssignmentName,

  /// The name of the enrollment account.
  required final pulumi.Input<String> enrollmentAccountName,

  /// The properties of the billing role assignment.
  final pulumi.Input<BillingRoleAssignmentProperties?>? properties,

  /// Dictionary of metadata associated with the resource. It may not be populated for all resource types. Maximum key/value length supported of 256 characters. Keys/value should not empty value nor null. Keys can not contain &lt; &gt; % & \ ? /
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountName': billingAccountName,
      'billingRoleAssignmentName': ?billingRoleAssignmentName,
      'enrollmentAccountName': enrollmentAccountName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BillingRoleAssignmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountName: pulumi.decodeInput(
        map['billingAccountName'],
        pulumi.decodeString,
      ),
      billingRoleAssignmentName: pulumi.decodeOptionalInput(
        map['billingRoleAssignmentName'],
        pulumi.decodeString,
      ),
      enrollmentAccountName: pulumi.decodeInput(
        map['enrollmentAccountName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BillingRoleAssignmentProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
