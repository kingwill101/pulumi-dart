// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enrollment_properties.dart';

/// {@template pulumi_azureresiliencemanagement_enrollment_args_doc}
/// The set of arguments for Enrollment.
/// {@endtemplate}
/// {@macro pulumi_azureresiliencemanagement_enrollment_args_doc}
class const EnrollmentArgs({
  /// The name of the enrollment.
  final pulumi.Input<String?>? enrollmentName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<EnrollmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the usage plan.
  required final pulumi.Input<String> usagePlanName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enrollmentName': ?enrollmentName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            EnrollmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'usagePlanName': usagePlanName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enrollmentName: pulumi.decodeOptionalInput(
        map['enrollmentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        EnrollmentProperties.fromMap,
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
