// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification determining how headers are added to requests or responses.
class const HttpHeaderOptionResponseComputeBeta({
  /// The name of the header.
  required final pulumi.Input<String> headerName,

  /// The value of the header to add.
  required final pulumi.Input<String> headerValue,

  /// If false, headerValue is appended to any values that already exist for the header. If true, headerValue is set for the header, discarding any values that were set for that header. The default value is false.
  required final pulumi.Input<bool> replace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerName': headerName,
      'headerValue': headerValue,
      'replace': replace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      headerValue: pulumi.decodeInput(map['headerValue'], pulumi.decodeString),
      replace: pulumi.decodeInput(map['replace'], pulumi.decodeBool),
    );
  }
}
