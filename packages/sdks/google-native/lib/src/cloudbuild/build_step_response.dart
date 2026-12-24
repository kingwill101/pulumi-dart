// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_span_response.dart';
import 'volume_response.dart';

/// A step in the build pipeline.
class const BuildStepResponse({
  /// Allow this build step to fail without failing the entire build if and only if the exit code is one of the specified codes. If allow_failure is also specified, this field will take precedence.
  required final pulumi.Input<List<int>> allowExitCodes,

  /// Allow this build step to fail without failing the entire build. If false, the entire build will fail if this step fails. Otherwise, the build will succeed, but this step will still have a failure status. Error information will be reported in the failure_detail field.
  required final pulumi.Input<bool> allowFailure,

  /// A list of arguments that will be presented to the step when it is started. If the image used to run the step's container has an entrypoint, the `args` are used as arguments to that entrypoint. If the image does not define an entrypoint, the first element in args is used as the entrypoint, and the remainder will be used as arguments.
  required final pulumi.Input<List<String>> args,

  /// Option to include built-in and custom substitutions as env variables for this build step. This option will override the global option in BuildOption.
  required final pulumi.Input<bool> automapSubstitutions,

  /// Working directory to use when running this step's container. If this value is a relative path, it is relative to the build's working directory. If this value is absolute, it may be outside the build's working directory, in which case the contents of the path may not be persisted across build step executions, unless a `volume` for that path is specified. If the build specifies a `RepoSource` with `dir` and a step with a `dir`, which specifies an absolute path, the `RepoSource` `dir` is ignored for the step's execution.
  required final pulumi.Input<String> dir,

  /// Entrypoint to be used instead of the build step image's default entrypoint. If unset, the image's default entrypoint is used.
  required final pulumi.Input<String> entrypoint,

  /// A list of environment variable definitions to be used when running a step. The elements are of the form "KEY=VALUE" for the environment variable "KEY" being given the value "VALUE".
  required final pulumi.Input<List<String>> env,

  /// Return code from running the step.
  required final pulumi.Input<int> exitCode,

  /// The name of the container image that will run this particular build step. If the image is available in the host's Docker daemon's cache, it will be run directly. If not, the host will attempt to pull the image first, using the builder service account's credentials if necessary. The Docker daemon's cache will already have the latest versions of all of the officially supported build steps ([https://github.com/GoogleCloudPlatform/cloud-builders](https://github.com/GoogleCloudPlatform/cloud-builders)). The Docker daemon will also have cached many of the layers for some popular images, like "ubuntu", "debian", but they will be refreshed at the time you attempt to use them. If you built an image in a previous build step, it will be stored in the host's Docker daemon's cache and is available to use as the name for a later build step.
  required final pulumi.Input<String> name,

  /// Stores timing information for pulling this build step's builder image only.
  required final pulumi.Input<TimeSpanResponse> pullTiming,

  /// A shell script to be executed in the step. When script is provided, the user cannot specify the entrypoint or args.
  required final pulumi.Input<String> script,

  /// A list of environment variables which are encrypted using a Cloud Key Management Service crypto key. These values must be specified in the build's `Secret`.
  required final pulumi.Input<List<String>> secretEnv,

  /// Status of the build step. At this time, build step status is only updated on build completion; step status is not updated in real-time as the build progresses.
  required final pulumi.Input<String> status,

  /// Time limit for executing this build step. If not defined, the step has no time limit and will be allowed to continue to run until either it completes or the build itself times out.
  required final pulumi.Input<String> timeout,

  /// Stores timing information for executing this build step.
  required final pulumi.Input<TimeSpanResponse> timing,

  /// List of volumes to mount into the build step. Each volume is created as an empty volume prior to execution of the build step. Upon completion of the build, volumes and their contents are discarded. Using a named volume in only one step is not valid as it is indicative of a build request with an incorrect configuration.
  required final pulumi.Input<List<VolumeResponse>> volumes,

  /// The ID(s) of the step(s) that this build step depends on. This build step will not start until all the build steps in `wait_for` have completed successfully. If `wait_for` is empty, this build step will start when all previous build steps in the `Build.Steps` list have completed successfully.
  required final pulumi.Input<List<String>> waitFor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowExitCodes': allowExitCodes,
      'allowFailure': allowFailure,
      'args': args,
      'automapSubstitutions': automapSubstitutions,
      'dir': dir,
      'entrypoint': entrypoint,
      'env': env,
      'exitCode': exitCode,
      'name': name,
      'pullTiming':
          pulumi.Input.mapInputValue<TimeSpanResponse, Map<String, dynamic>>(
            pullTiming,
            (value) => value.toMap(),
          ),
      'script': script,
      'secretEnv': secretEnv,
      'status': status,
      'timeout': timeout,
      'timing':
          pulumi.Input.mapInputValue<TimeSpanResponse, Map<String, dynamic>>(
            timing,
            (value) => value.toMap(),
          ),
      'volumes':
          pulumi.Input.mapInputValue<
            List<VolumeResponse>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<VolumeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'waitFor': waitFor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowExitCodes: pulumi.decodeInput(
        map['allowExitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      allowFailure: pulumi.decodeInput(map['allowFailure'], pulumi.decodeBool),
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      automapSubstitutions: pulumi.decodeInput(
        map['automapSubstitutions'],
        pulumi.decodeBool,
      ),
      dir: pulumi.decodeInput(map['dir'], pulumi.decodeString),
      entrypoint: pulumi.decodeInput(map['entrypoint'], pulumi.decodeString),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      exitCode: pulumi.decodeInput(map['exitCode'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pullTiming: pulumi.decodeObjectInput(
        map['pullTiming'],
        TimeSpanResponse.fromMap,
      ),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
      secretEnv: pulumi.decodeInput(
        map['secretEnv'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
      timing: pulumi.decodeObjectInput(map['timing'], TimeSpanResponse.fromMap),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeResponse.fromMap),
      ),
      waitFor: pulumi.decodeInput(
        map['waitFor'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
