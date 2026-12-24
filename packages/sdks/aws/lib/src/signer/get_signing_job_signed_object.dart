// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_signing_job_signed_object_s3.dart';

class const GetSigningJobSignedObject({
  required final pulumi.Input<List<GetSigningJobSignedObjectS3>> s3s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3s':
          pulumi.Input.mapInputValue<
            List<GetSigningJobSignedObjectS3>,
            List<Map<String, dynamic>>
          >(
            s3s,
            (value) =>
                pulumi.Input.encodeList<
                  GetSigningJobSignedObjectS3,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3s: pulumi.decodeInput(
        map['s3s'],
        (value) =>
            pulumi.decodeObjectList(value, GetSigningJobSignedObjectS3.fromMap),
      ),
    );
  }
}
