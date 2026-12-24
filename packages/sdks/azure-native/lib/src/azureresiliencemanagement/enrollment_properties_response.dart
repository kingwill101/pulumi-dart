// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Definition of enrollment properties.
class const EnrollmentPropertiesResponse({
  /// Details of any errors encountered during Enrollment create or update.
  required final pulumi.Input<ErrorDetailResponse> errorDetails,

  /// Provisioning state of the enrollment.
  required final pulumi.Input<String> provisioningState,

  /// ARM resource identifier of the service group associated with this usage plan.
  required final pulumi.Input<String> serviceGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            errorDetails,
            (value) => value.toMap(),
          ),
      'provisioningState': provisioningState,
      'serviceGroupId': serviceGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeObjectInput(
        map['errorDetails'],
        ErrorDetailResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceGroupId: pulumi.decodeInput(
        map['serviceGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
