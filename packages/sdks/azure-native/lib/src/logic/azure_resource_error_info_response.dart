// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The azure resource error info.
class const AzureResourceErrorInfoResponse({
  /// The error code.
  required final pulumi.Input<String> code,

  /// The error details.
  final pulumi.Input<List<AzureResourceErrorInfoResponse>?>? details,

  /// The error message.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureResourceErrorInfoResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  AzureResourceErrorInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureResourceErrorInfoResponse.fromMap,
        ),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
