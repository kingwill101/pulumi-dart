// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_programenrollment_get_edu_enrollment_args_doc}
/// Arguments for getEduEnrollment.
/// {@endtemplate}
/// {@macro pulumi_programenrollment_get_edu_enrollment_args_doc}
class const GetEduEnrollmentArgs({
  /// The name of the edu enrollment
  required final pulumi.Input<String> enrollmentName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enrollmentName': enrollmentName,
      'resourceGroupName': resourceGroupName,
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
    );
  }
}
