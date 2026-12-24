// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'typed_error_info_response.dart';

/// Error definition.
class const ErrorDefinitionResponse({
  /// Additional scenario specific error details.
  required final pulumi.Input<List<TypedErrorInfoResponse>> additionalInfo,

  /// Service specific error code which serves as the substatus for the HTTP error code.
  required final pulumi.Input<String> code,

  /// Internal error details.
  required final pulumi.Input<List<ErrorDefinitionResponse>> details,

  /// Description of the error.
  required final pulumi.Input<String> message,

  /// The target of the error.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfo':
          pulumi.Input.mapInputValue<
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
      'code': code,
      'details':
          pulumi.Input.mapInputValue<
            List<ErrorDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorDefinitionResponse,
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
            pulumi.decodeObjectList(value, TypedErrorInfoResponse.fromMap),
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeInput(
        map['details'],
        (value) =>
            pulumi.decodeObjectList(value, ErrorDefinitionResponse.fromMap),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
