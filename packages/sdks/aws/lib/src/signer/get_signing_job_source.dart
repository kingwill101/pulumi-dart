// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_signing_job_source_s3.dart';

class const GetSigningJobSource({
  required final pulumi.Input<List<GetSigningJobSourceS3>> s3s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3s':
          pulumi.Input.mapInputValue<
            List<GetSigningJobSourceS3>,
            List<Map<String, dynamic>>
          >(
            s3s,
            (value) =>
                pulumi.Input.encodeList<
                  GetSigningJobSourceS3,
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
            pulumi.decodeObjectList(value, GetSigningJobSourceS3.fromMap),
      ),
    );
  }
}
