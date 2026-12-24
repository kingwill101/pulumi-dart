// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'typed_error_info_response.dart';

/// Error information.
class const ExtendedErrorInfoResponse({
  /// The additional error information.
  final pulumi.Input<List<TypedErrorInfoResponse>?>? additionalInfo,

  /// The error code.
  final pulumi.Input<String?>? code,

  /// The error details.
  final pulumi.Input<List<ExtendedErrorInfoResponse>?>? details,

  /// The error message.
  final pulumi.Input<String?>? message,

  /// The target of the error.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfo':
          ?pulumi.Input.mapOptionalInputValue<
            List<TypedErrorInfoResponse>,
            List<Map<String, dynamic>>
          >(
            additionalInfo,
            (value) =>
                pulumi.Input.encodeList<
                  TypedErrorInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'code': ?code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtendedErrorInfoResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ExtendedErrorInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': ?message,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInfo: pulumi.decodeOptionalInput(
        map['additionalInfo'],
        (value) =>
            pulumi.decodeObjectList(value, TypedErrorInfoResponse.fromMap),
      ),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) =>
            pulumi.decodeObjectList(value, ExtendedErrorInfoResponse.fromMap),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
