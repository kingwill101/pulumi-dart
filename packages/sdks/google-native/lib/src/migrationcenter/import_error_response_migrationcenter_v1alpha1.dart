// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A resource that reports the errors encountered while processing an import job.
class const ImportErrorResponseMigrationcenterV1alpha1({
  /// The error information.
  required final pulumi.Input<String> errorDetails,

  /// The severity of the error.
  required final pulumi.Input<String> severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorDetails': errorDetails,
      'severity': severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorDetails: pulumi.decodeInput(
        map['errorDetails'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
    );
  }
}
