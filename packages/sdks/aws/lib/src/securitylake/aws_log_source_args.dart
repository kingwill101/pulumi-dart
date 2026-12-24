// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_log_source_source.dart';

/// {@template pulumi_securitylake_aws_log_source_aws_log_source_args_doc}
/// The set of arguments for AwsLogSource.
/// {@endtemplate}
/// {@macro pulumi_securitylake_aws_log_source_aws_log_source_args_doc}
class const AwsLogSourceArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specify the natively-supported AWS service to add as a source in Security Lake.
  required final pulumi.Input<AwsLogSourceSource> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'source':
          pulumi.Input.mapInputValue<AwsLogSourceSource, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      source: pulumi.decodeObjectInput(
        map['source'],
        AwsLogSourceSource.fromMap,
      ),
    );
  }
}
