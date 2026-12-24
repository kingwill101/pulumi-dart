// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_additional_info_response.dart';

/// The error additional info
class const DeploymentStacksDiagnosticResponse({
  /// Additional error information.
  final pulumi.Input<List<ErrorAdditionalInfoResponse>?>? additionalInfo,

  /// The error code.
  required final pulumi.Input<String> code,

  /// Denotes the additional response level.
  required final pulumi.Input<String> level,

  /// The error message.
  required final pulumi.Input<String> message,

  /// The error target.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfo':
          ?pulumi.Input.mapOptionalInputValue<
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
      'level': level,
      'message': message,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInfo: pulumi.decodeOptionalInput(
        map['additionalInfo'],
        (value) =>
            pulumi.decodeObjectList(value, ErrorAdditionalInfoResponse.fromMap),
      ),
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
