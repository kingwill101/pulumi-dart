// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_group_response.dart';
import 'error_detail_response.dart';

/// Details of the Program EduEnrollment.
class const EduEnrollmentPropertiesResponse({
  /// The domain groups associated with this enrollment.
  required final pulumi.Input<List<DomainGroupResponse>> domains,

  /// Failure detail when provisioningState is Failed. Omitted otherwise.
  required final pulumi.Input<ErrorDetailResponse> failureReason,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains':
          pulumi.Input.mapInputValue<
            List<DomainGroupResponse>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  DomainGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failureReason':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            failureReason,
            (value) => value.toMap(),
          ),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(value, DomainGroupResponse.fromMap),
      ),
      failureReason: pulumi.decodeObjectInput(
        map['failureReason'],
        ErrorDetailResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
