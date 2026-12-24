// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_additional_info_response.dart';

/// Common error response for all Azure Resource Manager APIs to return error details for failed operations. (This also follows the OData error response format.)
class const ErrorResponseResponse({
  /// The error additional info.
  required final pulumi.Input<List<ErrorAdditionalInfoResponse>> additionalInfo,

  /// The error code.
  required final pulumi.Input<String> code,

  /// The error details.
  required final pulumi.Input<List<ErrorResponseResponse>> details,

  /// The error message.
  required final pulumi.Input<String> message,

  /// The error target.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfo':
          pulumi.Input.mapInputValue<
            List<ErrorAdditionalInfoResponse>,
            List<Map<String, dynamic>>
          >(
            additionalInfo,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorAdditionalInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'code': code,
      'details':
          pulumi.Input.mapInputValue<
            List<ErrorResponseResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorResponseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInfo: pulumi.decodeInput(
        map['additionalInfo'],
        (value) =>
            pulumi.decodeObjectList(value, ErrorAdditionalInfoResponse.fromMap),
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeInput(
        map['details'],
        (value) =>
            pulumi.decodeObjectList(value, ErrorResponseResponse.fromMap),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
