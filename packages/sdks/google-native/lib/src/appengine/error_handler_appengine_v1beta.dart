// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_handler_error_code_appengine_v1beta.dart';

/// Custom static error page to be served when an error occurs.
class const ErrorHandlerAppengineV1beta({
  /// Error condition this handler applies to.
  final pulumi.Input<ErrorHandlerErrorCodeAppengineV1beta?>? errorCode,

  /// MIME type of file. Defaults to text/html.
  final pulumi.Input<String?>? mimeType,

  /// Static file content to be served for this error.
  final pulumi.Input<String?>? staticFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorHandlerErrorCodeAppengineV1beta,
            String
          >(errorCode, (value) => value.wireValue),
      'mimeType': ?mimeType,
      'staticFile': ?staticFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeEnumOptionalInput(
        map['errorCode'],
        ErrorHandlerErrorCodeAppengineV1beta.fromValue,
      ),
      mimeType: pulumi.decodeOptionalInput(
        map['mimeType'],
        pulumi.decodeString,
      ),
      staticFile: pulumi.decodeOptionalInput(
        map['staticFile'],
        pulumi.decodeString,
      ),
    );
  }
}
