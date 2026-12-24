// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azureresiliencemanagement_get_enrollment_args_doc}
/// Arguments for getEnrollment.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_get_enrollment_args_doc}
class const GetEnrollmentArgs({
  /// The name of the enrollment.
  required final pulumi.Input<String> enrollmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the usage plan.
  required final pulumi.Input<String> usagePlanName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enrollmentName': enrollmentName,
      'resourceGroupName': resourceGroupName,
      'usagePlanName': usagePlanName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enrollmentName: pulumi.decodeInput(
        map['enrollmentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      usagePlanName: pulumi.decodeInput(
        map['usagePlanName'],
        pulumi.decodeString,
      ),
    );
  }
}
