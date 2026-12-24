// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An error that occurred when resizing a pool.
class const ResizeErrorResponse({
  /// An identifier for the error. Codes are invariant and are intended to be consumed programmatically.
  required final pulumi.Input<String> code,

  /// Additional details about the error.
  final pulumi.Input<List<ResizeErrorResponse>?>? details,

  /// A message describing the error, intended to be suitable for display in a user interface.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResizeErrorResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ResizeErrorResponse,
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
        (value) => pulumi.decodeObjectList(value, ResizeErrorResponse.fromMap),
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
