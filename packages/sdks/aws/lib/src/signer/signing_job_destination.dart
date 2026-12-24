// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signing_job_destination_s3.dart';

class const SigningJobDestination({
  /// A configuration block describing the S3 Destination object: See S3 Destination below for details.
  required final pulumi.Input<SigningJobDestinationS3> s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3':
          pulumi.Input.mapInputValue<
            SigningJobDestinationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3: pulumi.decodeObjectInput(map['s3'], SigningJobDestinationS3.fromMap),
    );
  }
}
