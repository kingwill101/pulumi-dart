// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_table_integration_encryption.dart';
import 's3_table_integration_timeouts.dart';

/// {@template pulumi_observabilityadmin_s3_table_integration_s3_table_integration_args_doc}
/// The set of arguments for S3TableIntegration.
/// {@endtemplate}
/// {@macro pulumi_observabilityadmin_s3_table_integration_s3_table_integration_args_doc}
class const S3TableIntegrationArgs({
  /// Encryption configuration block. Documented below.
  required final pulumi.Input<S3TableIntegrationEncryption> encryption,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role that grants the S3 Table integration permissions to access necessary resources.
  required final pulumi.Input<String> roleArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<S3TableIntegrationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          pulumi.Input.mapInputValue<
            S3TableIntegrationEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'region': ?region,
      'roleArn': roleArn,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            S3TableIntegrationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeObjectInput(
        map['encryption'],
        S3TableIntegrationEncryption.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        S3TableIntegrationTimeouts.fromMap,
      ),
    );
  }
}
