// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImportJobExecutionReportExecutionErrorFileValidationRowErrorError({
  /// (Output)
  /// The error information.
  final pulumi.Input<String?>? errorDetails,

  /// (Output)
  /// The severity of the error.
  /// Possible values:
  /// ERROR
  /// WARNING
  /// INFO
  final pulumi.Input<String?>? severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails': ?errorDetails,
      'severity': ?severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeOptionalInput(
        map['errorDetails'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeString,
      ),
    );
  }
}
