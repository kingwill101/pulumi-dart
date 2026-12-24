// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom static error page to be served when an error occurs.
class const ErrorHandlerResponseAppengineV1beta({
  /// Error condition this handler applies to.
  required final pulumi.Input<String> errorCode,

  /// MIME type of file. Defaults to text/html.
  required final pulumi.Input<String> mimeType,

  /// Static file content to be served for this error.
  required final pulumi.Input<String> staticFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': errorCode,
      'mimeType': mimeType,
      'staticFile': staticFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeInput(map['errorCode'], pulumi.decodeString),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
      staticFile: pulumi.decodeInput(map['staticFile'], pulumi.decodeString),
    );
  }
}
