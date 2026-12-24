// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_variable.dart';
import 'pre_build_step.dart';

/// Configuration of the build.
class const BuildConfiguration({
  /// Base OS used to build and run the app.
  final pulumi.Input<String?>? baseOs,

  /// List of environment variables to be passed to the build, secrets should not be used in environment variable.
  final pulumi.Input<List<EnvironmentVariable>?>? environmentVariables,

  /// Platform to be used to build and run the app.
  final pulumi.Input<String?>? platform,

  /// Platform version to be used to build and run the app.
  final pulumi.Input<String?>? platformVersion,

  /// List of steps to perform before the build.
  final pulumi.Input<List<PreBuildStep>?>? preBuildSteps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseOs': ?baseOs,
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platform': ?platform,
      'platformVersion': ?platformVersion,
      'preBuildSteps':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreBuildStep>,
            List<Map<String, dynamic>>
          >(
            preBuildSteps,
            (value) =>
                pulumi.Input.encodeList<PreBuildStep, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseOs: pulumi.decodeOptionalInput(map['baseOs'], pulumi.decodeString),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(value, EnvironmentVariable.fromMap),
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
        (value) => pulumi.decodeObjectList(value, PreBuildStep.fromMap),
      ),
    );
  }
}
