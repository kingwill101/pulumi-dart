// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_error_base_response.dart';
import 'inner_error_response.dart';

/// Api error.
class const ApiErrorResponse({
  /// The error code.
  final pulumi.Input<String?>? code,

  /// The Api error details
  final pulumi.Input<List<ApiErrorBaseResponse>?>? details,

  /// The Api inner error
  final pulumi.Input<InnerErrorResponse?>? innererror,

  /// The error message.
  final pulumi.Input<String?>? message,

  /// The target of the particular error.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiErrorBaseResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ApiErrorBaseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'innererror':
          ?pulumi.Input.mapOptionalInputValue<
            InnerErrorResponse,
            Map<String, dynamic>
          >(innererror, (value) => value.toMap()),
      'message': ?message,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeObjectList(value, ApiErrorBaseResponse.fromMap),
      ),
      innererror: pulumi.decodeOptionalObjectInput(
        map['innererror'],
        InnerErrorResponse.fromMap,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
