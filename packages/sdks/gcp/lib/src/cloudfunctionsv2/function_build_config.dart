// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_build_config_on_deploy_update_policy.dart';
import 'function_build_config_source.dart';

class const FunctionBuildConfig({
  /// Security patches are applied automatically to the runtime without requiring
  /// the function to be redeployed.
  final pulumi.Input<Map<String, dynamic>?>? automaticUpdatePolicy,

  /// (Output)
  /// The Cloud Build name of the latest successful
  /// deployment of the function.
  final pulumi.Input<String?>? build,

  /// User managed repository created in Artifact Registry optionally with a customer managed encryption key.
  final pulumi.Input<String?>? dockerRepository,

  /// The name of the function (as defined in source code) that will be executed.
  /// Defaults to the resource name suffix, if not specified. For backward
  /// compatibility, if function with given name is not found, then the system
  /// will try to use function named "function". For Node.js this is name of a
  /// function exported by the module specified in source_location.
  final pulumi.Input<String?>? entryPoint,

  /// User-provided build-time environment variables for the function.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Security patches are only applied when a function is redeployed.
  /// Structure is documented below.
  final pulumi.Input<FunctionBuildConfigOnDeployUpdatePolicy?>?
  onDeployUpdatePolicy,

  /// The runtime in which to run the function. Required when deploying a new
  /// function, optional when updating an existing function.
  final pulumi.Input<String?>? runtime,

  /// The fully-qualified name of the service account to be used for building the container.
  final pulumi.Input<String?>? serviceAccount,

  /// The location of the function source code.
  /// Structure is documented below.
  final pulumi.Input<FunctionBuildConfigSource?>? source,

  /// Name of the Cloud Build Custom Worker Pool that should be used to build the function.
  final pulumi.Input<String?>? workerPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticUpdatePolicy': ?automaticUpdatePolicy,
      'build': ?build,
      'dockerRepository': ?dockerRepository,
      'entryPoint': ?entryPoint,
      'environmentVariables': ?environmentVariables,
      'onDeployUpdatePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionBuildConfigOnDeployUpdatePolicy,
            Map<String, dynamic>
          >(onDeployUpdatePolicy, (value) => value.toMap()),
      'runtime': ?runtime,
      'serviceAccount': ?serviceAccount,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionBuildConfigSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'workerPool': ?workerPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticUpdatePolicy: pulumi.decodeOptionalInput(
        map['automaticUpdatePolicy'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      build: pulumi.decodeOptionalInput(map['build'], pulumi.decodeString),
      dockerRepository: pulumi.decodeOptionalInput(
        map['dockerRepository'],
        pulumi.decodeString,
      ),
      entryPoint: pulumi.decodeOptionalInput(
        map['entryPoint'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      onDeployUpdatePolicy: pulumi.decodeOptionalObjectInput(
        map['onDeployUpdatePolicy'],
        FunctionBuildConfigOnDeployUpdatePolicy.fromMap,
      ),
      runtime: pulumi.decodeOptionalInput(map['runtime'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        FunctionBuildConfigSource.fromMap,
      ),
      workerPool: pulumi.decodeOptionalInput(
        map['workerPool'],
        pulumi.decodeString,
      ),
    );
  }
}
