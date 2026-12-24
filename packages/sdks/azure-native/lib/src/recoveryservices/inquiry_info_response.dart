// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';
import 'workload_inquiry_details_response.dart';

/// Details about inquired protectable items under a given container.
class const InquiryInfoResponse({
  /// Error Details if the Status is non-success.
  final pulumi.Input<ErrorDetailResponse?>? errorDetail,

  /// Inquiry Details which will have workload specific details.
  /// For e.g. - For SQL and oracle this will contain different details.
  final pulumi.Input<List<WorkloadInquiryDetailsResponse>?>? inquiryDetails,

  /// Inquiry Status for this container such as
  /// InProgress | Failed | Succeeded
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetail':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(errorDetail, (value) => value.toMap()),
      'inquiryDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkloadInquiryDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            inquiryDetails,
            (value) =>
                pulumi.Input.encodeList<
                  WorkloadInquiryDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetail: pulumi.decodeOptionalObjectInput(
        map['errorDetail'],
        ErrorDetailResponse.fromMap,
      ),
      inquiryDetails: pulumi.decodeOptionalInput(
        map['inquiryDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkloadInquiryDetailsResponse.fromMap,
        ),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
