// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssessmentAssessmentReportsDestination({
  /// Destination of the assessment report. This value be in the form `s3://{bucket_name}`.
  required final pulumi.Input<String> destination,

  /// Destination type. Currently, `S3` is the only valid value.
  required final pulumi.Input<String> destinationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'destinationType': destinationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      destinationType: pulumi.decodeInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
    );
  }
}
