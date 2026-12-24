// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_build_config_on_deploy_update_policy.dart';
import 'get_function_build_config_source.dart';

class const GetFunctionBuildConfig({
  /// Security patches are applied automatically to the runtime without requiring
  /// the function to be redeployed.
  required final pulumi.Input<List<Map<String, dynamic>>>
  automaticUpdatePolicies,

  /// The Cloud Build name of the latest successful
  /// deployment of the function.
  required final pulumi.Input<String> build,

  /// User managed repository created in Artifact Registry optionally with a customer managed encryption key.
  required final pulumi.Input<String> dockerRepository,

  /// The name of the function (as defined in source code) that will be executed.
  /// Defaults to the resource name suffix, if not specified. For backward
  /// compatibility, if function with given name is not found, then the system
  /// will try to use function named "function". For Node.js this is name of a
  /// function exported by the module specified in source_location.
  required final pulumi.Input<String> entryPoint,

  /// User-provided build-time environment variables for the function.
  required final pulumi.Input<Map<String, String>> environmentVariables,

  /// Security patches are only applied when a function is redeployed.
  required final pulumi.Input<List<GetFunctionBuildConfigOnDeployUpdatePolicy>>
  onDeployUpdatePolicies,

  /// The runtime in which to run the function. Required when deploying a new
  /// function, optional when updating an existing function.
  required final pulumi.Input<String> runtime,

  /// The fully-qualified name of the service account to be used for building the container.
  required final pulumi.Input<String> serviceAccount,

  /// The location of the function source code.
  required final pulumi.Input<List<GetFunctionBuildConfigSource>> sources,

  /// Name of the Cloud Build Custom Worker Pool that should be used to build the function.
  required final pulumi.Input<String> workerPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticUpdatePolicies': automaticUpdatePolicies,
      'build': build,
      'dockerRepository': dockerRepository,
      'entryPoint': entryPoint,
      'environmentVariables': environmentVariables,
      'onDeployUpdatePolicies':
          pulumi.Input.mapInputValue<
            List<GetFunctionBuildConfigOnDeployUpdatePolicy>,
            List<Map<String, dynamic>>
          >(
            onDeployUpdatePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionBuildConfigOnDeployUpdatePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtime': runtime,
      'serviceAccount': serviceAccount,
      'sources':
          pulumi.Input.mapInputValue<
            List<GetFunctionBuildConfigSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionBuildConfigSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workerPool': workerPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticUpdatePolicies: pulumi.decodeInput(
        map['automaticUpdatePolicies'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      build: pulumi.decodeInput(map['build'], pulumi.decodeString),
      dockerRepository: pulumi.decodeInput(
        map['dockerRepository'],
        pulumi.decodeString,
      ),
      entryPoint: pulumi.decodeInput(map['entryPoint'], pulumi.decodeString),
      environmentVariables: pulumi.decodeInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      onDeployUpdatePolicies: pulumi.decodeInput(
        map['onDeployUpdatePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionBuildConfigOnDeployUpdatePolicy.fromMap,
        ),
      ),
      runtime: pulumi.decodeInput(map['runtime'], pulumi.decodeString),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionBuildConfigSource.fromMap,
        ),
      ),
      workerPool: pulumi.decodeInput(map['workerPool'], pulumi.decodeString),
    );
  }
}
