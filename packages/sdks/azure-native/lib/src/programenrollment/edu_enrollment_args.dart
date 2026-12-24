// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'edu_enrollment_properties.dart';

/// {@template pulumi_programenrollment_edu_enrollment_args_doc}
/// The set of arguments for EduEnrollment.
/// {@endtemplate}
/// {@macro pulumi_programenrollment_edu_enrollment_args_doc}
class const EduEnrollmentArgs({
  /// The name of the edu enrollment
  final pulumi.Input<String?>? enrollmentName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<EduEnrollmentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enrollmentName': ?enrollmentName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            EduEnrollmentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enrollmentName: pulumi.decodeOptionalInput(
        map['enrollmentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        EduEnrollmentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
