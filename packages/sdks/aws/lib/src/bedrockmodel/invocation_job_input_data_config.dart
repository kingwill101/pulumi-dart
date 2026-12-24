// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_job_input_data_config_s3_input_data_config.dart';

class const InvocationJobInputDataConfig({
  /// Location of the S3 input data. See `s3InputDataConfig` Block below.
  required final pulumi.Input<InvocationJobInputDataConfigS3InputDataConfig>
  s3InputDataConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3InputDataConfig':
          pulumi.Input.mapInputValue<
            InvocationJobInputDataConfigS3InputDataConfig,
            Map<String, dynamic>
          >(s3InputDataConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3InputDataConfig: pulumi.decodeObjectInput(
        map['s3InputDataConfig'],
        InvocationJobInputDataConfigS3InputDataConfig.fromMap,
      ),
    );
  }
}
