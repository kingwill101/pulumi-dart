// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_job_output_data_config_s3_output_data_config.dart';

class const InvocationJobOutputDataConfig({
  /// Location of the S3 output data. See `s3OutputDataConfig` Block below.
  required final pulumi.Input<InvocationJobOutputDataConfigS3OutputDataConfig>
  s3OutputDataConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3OutputDataConfig':
          pulumi.Input.mapInputValue<
            InvocationJobOutputDataConfigS3OutputDataConfig,
            Map<String, dynamic>
          >(s3OutputDataConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3OutputDataConfig: pulumi.decodeObjectInput(
        map['s3OutputDataConfig'],
        InvocationJobOutputDataConfigS3OutputDataConfig.fromMap,
      ),
    );
  }
}
