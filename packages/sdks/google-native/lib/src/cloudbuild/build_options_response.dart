// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_option_response.dart';
import 'volume_response.dart';

/// Optional arguments to enable specific features of builds.
class const BuildOptionsResponse({
  /// Option to include built-in and custom substitutions as env variables for all build steps.
  required final pulumi.Input<bool> automapSubstitutions,

  /// Optional. Option to specify how default logs buckets are setup.
  required final pulumi.Input<String> defaultLogsBucketBehavior,

  /// Requested disk size for the VM that runs the build. Note that this is *NOT* "disk free"; some of the space will be used by the operating system and build utilities. Also note that this is the minimum disk size that will be allocated for the build -- the build may run with a larger disk than requested. At present, the maximum disk size is 2000GB; builds that request more than the maximum are rejected with an error.
  required final pulumi.Input<String> diskSizeGb,

  /// Option to specify whether or not to apply bash style string operations to the substitutions. NOTE: this is always enabled for triggered builds and cannot be overridden in the build configuration file.
  required final pulumi.Input<bool> dynamicSubstitutions,

  /// A list of global environment variable definitions that will exist for all build steps in this build. If a variable is defined in both globally and in a build step, the variable will use the build step value. The elements are of the form "KEY=VALUE" for the environment variable "KEY" being given the value "VALUE".
  required final pulumi.Input<List<String>> env,

  /// Option to define build log streaming behavior to Cloud Storage.
  required final pulumi.Input<String> logStreamingOption,

  /// Option to specify the logging mode, which determines if and where build logs are stored.
  required final pulumi.Input<String> logging,

  /// Compute Engine machine type on which to run the build.
  required final pulumi.Input<String> machineType,

  /// Optional. Specification for execution on a `WorkerPool`. See [running builds in a private pool](https://cloud.google.com/build/docs/private-pools/run-builds-in-private-pool) for more information.
  required final pulumi.Input<PoolOptionResponse> pool,

  /// Requested verifiability options.
  required final pulumi.Input<String> requestedVerifyOption,

  /// A list of global environment variables, which are encrypted using a Cloud Key Management Service crypto key. These values must be specified in the build's `Secret`. These variables will be available to all build steps in this build.
  required final pulumi.Input<List<String>> secretEnv,

  /// Requested hash for SourceProvenance.
  required final pulumi.Input<List<String>> sourceProvenanceHash,

  /// Option to specify behavior when there is an error in the substitution checks. NOTE: this is always set to ALLOW_LOOSE for triggered builds and cannot be overridden in the build configuration file.
  required final pulumi.Input<String> substitutionOption,

  /// Global list of volumes to mount for ALL build steps Each volume is created as an empty volume prior to starting the build process. Upon completion of the build, volumes and their contents are discarded. Global volume names and paths cannot conflict with the volumes defined a build step. Using a global volume in a build with only one step is not valid as it is indicative of a build request with an incorrect configuration.
  required final pulumi.Input<List<VolumeResponse>> volumes,

  /// This field deprecated; please use `pool.name` instead.
  required final pulumi.Input<String> workerPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automapSubstitutions': automapSubstitutions,
      'defaultLogsBucketBehavior': defaultLogsBucketBehavior,
      'diskSizeGb': diskSizeGb,
      'dynamicSubstitutions': dynamicSubstitutions,
      'env': env,
      'logStreamingOption': logStreamingOption,
      'logging': logging,
      'machineType': machineType,
      'pool':
          pulumi.Input.mapInputValue<PoolOptionResponse, Map<String, dynamic>>(
            pool,
            (value) => value.toMap(),
          ),
      'requestedVerifyOption': requestedVerifyOption,
      'secretEnv': secretEnv,
      'sourceProvenanceHash': sourceProvenanceHash,
      'substitutionOption': substitutionOption,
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
      'workerPool': workerPool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automapSubstitutions: pulumi.decodeInput(
        map['automapSubstitutions'],
        pulumi.decodeBool,
      ),
      defaultLogsBucketBehavior: pulumi.decodeInput(
        map['defaultLogsBucketBehavior'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeString),
      dynamicSubstitutions: pulumi.decodeInput(
        map['dynamicSubstitutions'],
        pulumi.decodeBool,
      ),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logStreamingOption: pulumi.decodeInput(
        map['logStreamingOption'],
        pulumi.decodeString,
      ),
      logging: pulumi.decodeInput(map['logging'], pulumi.decodeString),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      pool: pulumi.decodeObjectInput(map['pool'], PoolOptionResponse.fromMap),
      requestedVerifyOption: pulumi.decodeInput(
        map['requestedVerifyOption'],
        pulumi.decodeString,
      ),
      secretEnv: pulumi.decodeInput(
        map['secretEnv'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceProvenanceHash: pulumi.decodeInput(
        map['sourceProvenanceHash'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      substitutionOption: pulumi.decodeInput(
        map['substitutionOption'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeResponse.fromMap),
      ),
      workerPool: pulumi.decodeInput(map['workerPool'], pulumi.decodeString),
    );
  }
}
