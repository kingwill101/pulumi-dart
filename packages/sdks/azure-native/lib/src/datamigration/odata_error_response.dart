// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Error information in OData format.
class const ODataErrorResponse({
  /// The machine-readable description of the error, such as 'InvalidRequest' or 'InternalServerError'
  final pulumi.Input<String?>? code,

  /// Inner errors that caused this error
  final pulumi.Input<List<ODataErrorResponse>?>? details,

  /// The human-readable description of the error
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'details':
          ?pulumi.Input.mapOptionalInputValue<
            List<ODataErrorResponse>,
            List<Map<String, dynamic>>
          >(
            details,
            (value) =>
                pulumi.Input.encodeList<
                  ODataErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      details: pulumi.decodeOptionalInput(
        map['details'],
        (value) => pulumi.decodeObjectList(value, ODataErrorResponse.fromMap),
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
