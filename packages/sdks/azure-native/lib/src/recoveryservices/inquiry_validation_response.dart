// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// Validation for inquired protectable items under a given container.
class const InquiryValidationResponse({
  /// Error Additional Detail in case the status is non-success.
  required final pulumi.Input<String> additionalDetail,

  /// Error Detail in case the status is non-success.
  final pulumi.Input<ErrorDetailResponse?>? errorDetail,

  /// Dictionary to store the count of ProtectableItems with key POType.
  required final pulumi.Input<dynamic> protectableItemCount,

  /// Status for the Inquiry Validation.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetail': additionalDetail,
      'errorDetail':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(errorDetail, (value) => value.toMap()),
      'protectableItemCount': protectableItemCount,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDetail: pulumi.decodeInput(
        map['additionalDetail'],
        pulumi.decodeString,
      ),
      errorDetail: pulumi.decodeOptionalObjectInput(
        map['errorDetail'],
        ErrorDetailResponse.fromMap,
      ),
      protectableItemCount: pulumi.decodeInput(
        map['protectableItemCount'],
        (value) => value,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
