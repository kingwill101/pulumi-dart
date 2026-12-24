// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'membership_default_result_configuration_output_configuration.dart';

class const MembershipDefaultResultConfiguration({
  required final pulumi.Input<
    MembershipDefaultResultConfigurationOutputConfiguration
  >
  outputConfiguration,

  /// The ARN of the IAM role which will be used to create the membership.
  /// - `output_configuration.s3.bucket` - (Required) - The name of the S3 bucket where the query results will be stored.
  /// - `output_configuration.s3.result_format` - (Required) - The format of the query results. Valid values are `PARQUET` and `CSV`.
  /// - `output_configuration.s3.key_prefix` - (Optional) - The prefix used for the query results.
  final pulumi.Input<String?>? roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outputConfiguration':
          pulumi.Input.mapInputValue<
            MembershipDefaultResultConfigurationOutputConfiguration,
            Map<String, dynamic>
          >(outputConfiguration, (value) => value.toMap()),
      'roleArn': ?roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputConfiguration: pulumi.decodeObjectInput(
        map['outputConfiguration'],
        MembershipDefaultResultConfigurationOutputConfiguration.fromMap,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
