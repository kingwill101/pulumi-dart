// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'additional_error_info_response.dart';

/// Provides additional information about an http error response.
class const CloudErrorResponse({
  /// Gets or sets additional error info.
  required final pulumi.Input<List<AdditionalErrorInfoResponse>> additionalInfo,

  /// Error code.
  final pulumi.Input<String?>? code,

  /// Gets or sets details for the error.
  required final pulumi.Input<List<CloudErrorResponse>> details,

  /// The error message parsed from the body of the http error response.
  final pulumi.Input<String?>? message,

  /// Gets or sets the target of the error.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfo':
          pulumi.Input.mapInputValue<
            List<AdditionalErrorInfoResponse>,
            List<Map<String, dynamic>>
          >(
            additionalInfo,
            (value) =>
                pulumi.Input.encodeList<
                  AdditionalErrorInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'code': ?code,
      'details':
          pulumi.Input.mapInputValue<
            List<CloudErrorResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  CloudErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': ?message,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInfo: pulumi.decodeInput(
        map['additionalInfo'],
        (value) =>
            pulumi.decodeObjectList(value, AdditionalErrorInfoResponse.fromMap),
      ),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeObjectList(value, CloudErrorResponse.fromMap),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
