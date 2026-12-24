// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Exception object for all custom exceptions
class const ReportableExceptionResponse({
  /// Actionable steps for this exception
  final pulumi.Input<String?>? actionableMessage,

  /// The path to the file where exception occurred
  final pulumi.Input<String?>? filePath,

  /// Coded numerical value that is assigned to a specific exception
  final pulumi.Input<int?>? hResult,

  /// The line number where exception occurred
  final pulumi.Input<String?>? lineNumber,

  /// Error message
  final pulumi.Input<String?>? message,

  /// Stack trace
  final pulumi.Input<String?>? stackTrace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionableMessage': ?actionableMessage,
      'filePath': ?filePath,
      'hResult': ?hResult,
      'lineNumber': ?lineNumber,
      'message': ?message,
      'stackTrace': ?stackTrace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionableMessage: pulumi.decodeOptionalInput(
        map['actionableMessage'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      hResult: pulumi.decodeOptionalInput(map['hResult'], pulumi.decodeInt),
      lineNumber: pulumi.decodeOptionalInput(
        map['lineNumber'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      stackTrace: pulumi.decodeOptionalInput(
        map['stackTrace'],
        pulumi.decodeString,
      ),
    );
  }
}
