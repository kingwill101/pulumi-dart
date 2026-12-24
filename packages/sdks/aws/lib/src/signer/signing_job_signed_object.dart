// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signing_job_signed_object_s3.dart';

class const SigningJobSignedObject({
  final pulumi.Input<List<SigningJobSignedObjectS3>?>? s3s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3s':
          ?pulumi.Input.mapOptionalInputValue<
            List<SigningJobSignedObjectS3>,
            List<Map<String, dynamic>>
          >(
            s3s,
            (value) =>
                pulumi.Input.encodeList<
                  SigningJobSignedObjectS3,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3s: pulumi.decodeOptionalInput(
        map['s3s'],
        (value) =>
            pulumi.decodeObjectList(value, SigningJobSignedObjectS3.fromMap),
      ),
    );
  }
}
