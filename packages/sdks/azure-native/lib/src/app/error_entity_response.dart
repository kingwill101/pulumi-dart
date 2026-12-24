// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Body of the error response returned from the API.
class const ErrorEntityResponse({
  /// Basic error code.
  final pulumi.Input<String?>? code,

  /// Error Details.
  final pulumi.Input<List<ErrorEntityResponse>?>? details,

  /// Type of error.
  final pulumi.Input<String?>? extendedCode,

  /// Inner errors.
  final pulumi.Input<List<ErrorEntityResponse>?>? innerErrors,

  /// Any details of the error.
  final pulumi.Input<String?>? message,

  /// Message template.
  final pulumi.Input<String?>? messageTemplate,

  /// Parameters for the template.
  final pulumi.Input<List<String>?>? parameters,

  /// The error target.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<ErrorEntityResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorEntityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extendedCode': ?extendedCode,
      'innerErrors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ErrorEntityResponse>,
            List<Map<String, dynamic>>
          >(
            innerErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorEntityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': ?message,
      'messageTemplate': ?messageTemplate,
      'parameters': ?parameters,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeObjectList(value, ErrorEntityResponse.fromMap),
      ),
      extendedCode: pulumi.decodeOptionalInput(
        map['extendedCode'],
        pulumi.decodeString,
      ),
      innerErrors: pulumi.decodeOptionalInput(
        map['innerErrors'],
        (value) => pulumi.decodeObjectList(value, ErrorEntityResponse.fromMap),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      messageTemplate: pulumi.decodeOptionalInput(
        map['messageTemplate'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
