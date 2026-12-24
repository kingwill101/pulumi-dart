// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_revision_build_config.dart';
import 'function_revision_service_config.dart';
import 'function_revision_timeouts.dart';

/// {@template pulumi_lambdaweb_function_revision_function_revision_args_doc}
/// The set of arguments for FunctionRevision.
/// {@endtemplate}
/// {@macro pulumi_lambdaweb_function_revision_function_revision_args_doc}
class const FunctionRevisionArgs({
  /// Build configuration for the revision. See `buildConfig` Block below.
  required final pulumi.Input<FunctionRevisionBuildConfig> buildConfig,

  /// Description of the revision.
  final pulumi.Input<String?>? description,

  /// Web function name.
  required final pulumi.Input<String> functionName,

  /// ARN of the KMS key used to encrypt the revision's code and environment variables.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Service configuration for the revision. See `serviceConfig` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<FunctionRevisionServiceConfig> serviceConfig,
  final pulumi.Input<FunctionRevisionTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildConfig':
          pulumi.Input.mapInputValue<
            FunctionRevisionBuildConfig,
            Map<String, dynamic>
          >(buildConfig, (value) => value.toMap()),
      'description': ?description,
      'functionName': functionName,
      'kmsKeyArn': ?kmsKeyArn,
      'region': ?region,
      'serviceConfig':
          pulumi.Input.mapInputValue<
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
      buildConfig: pulumi.decodeObjectInput(
        map['buildConfig'],
        FunctionRevisionBuildConfig.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceConfig: pulumi.decodeObjectInput(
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
