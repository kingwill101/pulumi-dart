// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_revision_build_config.dart';
import 'function_revision_service_config.dart';
import 'function_revision_timeouts.dart';

/// Input properties used for looking up and filtering FunctionRevision resources.
class const FunctionRevisionState({
  /// ARN of the revision.
  final pulumi.Input<String?>? arn,

  /// Build configuration for the revision. See `buildConfig` Block below.
  final pulumi.Input<FunctionRevisionBuildConfig?>? buildConfig,

  /// Description of the revision.
  final pulumi.Input<String?>? description,

  /// Web function name.
  final pulumi.Input<String?>? functionName,

  /// ARN of the KMS key used to encrypt the revision's code and environment variables.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the revision.
  final pulumi.Input<String?>? revisionId,

  /// Service configuration for the revision. See `serviceConfig` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<FunctionRevisionServiceConfig?>? serviceConfig,
  final pulumi.Input<FunctionRevisionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'buildConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionRevisionBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'description': ?description,
      'functionName': ?functionName,
      'kmsKeyArn': ?kmsKeyArn,
      'region': ?region,
      'revisionId': ?revisionId,
      'serviceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionRevisionServiceConfig,
            Map<String, dynamic>
          >(serviceConfig, (value) => value.toMap()),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionRevisionTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      buildConfig: pulumi.decodeOptionalObjectInput(
        map['buildConfig'],
        FunctionRevisionBuildConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
      serviceConfig: pulumi.decodeOptionalObjectInput(
        map['serviceConfig'],
        FunctionRevisionServiceConfig.fromMap,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FunctionRevisionTimeouts.fromMap,
      ),
    );
  }
}
