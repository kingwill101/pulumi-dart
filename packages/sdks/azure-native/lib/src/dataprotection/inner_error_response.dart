// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Inner Error
class const InnerErrorResponse({
  /// Any Key value pairs that can be provided to the client for additional  verbose information.
  final pulumi.Input<Map<String, String>?>? additionalInfo,

  /// Unique code for this error
  final pulumi.Input<String?>? code,

  /// Child Inner Error, to allow Nesting.
  final pulumi.Input<InnerErrorResponse?>? embeddedInnerError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalInfo': ?additionalInfo,
      'code': ?code,
      'embeddedInnerError':
          ?pulumi.Input.mapOptionalInputValue<
            InnerErrorResponse,
            Map<String, dynamic>
          >(embeddedInnerError, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalInfo: pulumi.decodeOptionalInput(
        map['additionalInfo'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      embeddedInnerError: pulumi.decodeOptionalObjectInput(
        map['embeddedInnerError'],
        InnerErrorResponse.fromMap,
      ),
    );
  }
}
