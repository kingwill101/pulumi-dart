// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_variable_response.dart';
import 'pre_build_step_response.dart';

/// Configuration of the build.
class const BuildConfigurationResponse({
  /// Base OS used to build and run the app.
  final pulumi.Input<String?>? baseOs,

  /// List of environment variables to be passed to the build, secrets should not be used in environment variable.
  final pulumi.Input<List<EnvironmentVariableResponse>?>? environmentVariables,

  /// Platform to be used to build and run the app.
  final pulumi.Input<String?>? platform,

  /// Platform version to be used to build and run the app.
  final pulumi.Input<String?>? platformVersion,

  /// List of steps to perform before the build.
  final pulumi.Input<List<PreBuildStepResponse>?>? preBuildSteps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseOs': ?baseOs,
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariableResponse>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platform': ?platform,
      'platformVersion': ?platformVersion,
      'preBuildSteps':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreBuildStepResponse>,
            List<Map<String, dynamic>>
          >(
            preBuildSteps,
            (value) =>
                pulumi.Input.encodeList<
                  PreBuildStepResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseOs: pulumi.decodeOptionalInput(map['baseOs'], pulumi.decodeString),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentVariableResponse.fromMap),
      ),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      platformVersion: pulumi.decodeOptionalInput(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      preBuildSteps: pulumi.decodeOptionalInput(
        map['preBuildSteps'],
        (value) => pulumi.decodeObjectList(value, PreBuildStepResponse.fromMap),
      ),
    );
  }
}
