// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_handler_error_code.dart';

/// Custom static error page to be served when an error occurs.
class const ErrorHandler({
  /// Error condition this handler applies to.
  final pulumi.Input<ErrorHandlerErrorCode?>? errorCode,

  /// MIME type of file. Defaults to text/html.
  final pulumi.Input<String?>? mimeType,

  /// Static file content to be served for this error.
  final pulumi.Input<String?>? staticFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode':
          ?pulumi.Input.mapOptionalInputValue<ErrorHandlerErrorCode, String>(
            errorCode,
            (value) => value.wireValue,
          ),
      'mimeType': ?mimeType,
      'staticFile': ?staticFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeEnumOptionalInput(
        map['errorCode'],
        ErrorHandlerErrorCode.fromValue,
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
