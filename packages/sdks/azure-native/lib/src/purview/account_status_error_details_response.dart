// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_model_response.dart';

/// Gets the account error details.
class const AccountStatusErrorDetailsResponse({
  /// Gets or sets the code.
  required final pulumi.Input<String> code,

  /// Gets or sets the details.
  required final pulumi.Input<List<ErrorModelResponse>> details,

  /// Gets or sets the messages.
  required final pulumi.Input<String> message,

  /// Gets or sets the target.
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'details':
          pulumi.Input.mapInputValue<
            List<ErrorModelResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorModelResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
      'target': target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeInput(
        map['details'],
        (value) => pulumi.decodeObjectList(value, ErrorModelResponse.fromMap),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
