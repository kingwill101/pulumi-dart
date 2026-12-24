// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inner_error_response.dart';

/// Error object used by layers that have access to localized content, and propagate that to user
class const UserFacingErrorResponse({
  /// Unique code for this error
  final pulumi.Input<String?>? code,

  /// Additional related Errors
  final pulumi.Input<List<UserFacingErrorResponse>?>? details,

  /// Inner Error
  final pulumi.Input<InnerErrorResponse?>? innerError,

  /// Whether the operation will be retryable or not
  final pulumi.Input<bool?>? isRetryable,

  /// Whether the operation is due to a user error or service error
  final pulumi.Input<bool?>? isUserError,
  final pulumi.Input<String?>? message,

  /// Any key value pairs that can be injected inside error object
  final pulumi.Input<Map<String, String>?>? properties,

  /// RecommendedAction � localized.
  final pulumi.Input<List<String>?>? recommendedAction,

  /// Target of the error.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserFacingErrorResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  UserFacingErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'innerError':
          ?pulumi.Input.mapOptionalInputValue<
            InnerErrorResponse,
            Map<String, dynamic>
          >(innerError, (value) => value.toMap()),
      'isRetryable': ?isRetryable,
      'isUserError': ?isUserError,
      'message': ?message,
      'properties': ?properties,
      'recommendedAction': ?recommendedAction,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) =>
            pulumi.decodeObjectList(value, UserFacingErrorResponse.fromMap),
      ),
      innerError: pulumi.decodeOptionalObjectInput(
        map['innerError'],
        InnerErrorResponse.fromMap,
      ),
      isRetryable: pulumi.decodeOptionalInput(
        map['isRetryable'],
        pulumi.decodeBool,
      ),
      isUserError: pulumi.decodeOptionalInput(
        map['isUserError'],
        pulumi.decodeBool,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      recommendedAction: pulumi.decodeOptionalInput(
        map['recommendedAction'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
