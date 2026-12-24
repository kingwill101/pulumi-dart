// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_build_artifact.dart';
import 'get_trigger_build_available_secret.dart';
import 'get_trigger_build_option.dart';
import 'get_trigger_build_secret.dart';
import 'get_trigger_build_source.dart';
import 'get_trigger_build_step.dart';

class const GetTriggerBuild({
  /// Artifacts produced by the build that should be uploaded upon successful completion of all build steps.
  required final pulumi.Input<List<GetTriggerBuildArtifact>> artifacts,

  /// Secrets and secret environment variables.
  required final pulumi.Input<List<GetTriggerBuildAvailableSecret>>
  availableSecrets,

  /// A list of images to be pushed upon the successful completion of all build steps.
  /// The images are pushed using the builder service account's credentials.
  /// The digests of the pushed images will be stored in the Build resource's results field.
  /// If any of the images fail to be pushed, the build status is marked FAILURE.
  required final pulumi.Input<List<String>> images,

  /// Google Cloud Storage bucket where logs should be written.
  /// Logs file names will be of the format ${logsBucket}/log-${build_id}.txt.
  required final pulumi.Input<String> logsBucket,

  /// Special options for this build.
  required final pulumi.Input<List<GetTriggerBuildOption>> options,

  /// TTL in queue for this build. If provided and the build is enqueued longer than this value,
  /// the build will expire and the build status will be EXPIRED.
  /// The TTL starts ticking from createTime.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s".
  required final pulumi.Input<String> queueTtl,

  /// Secrets to decrypt using Cloud Key Management Service.
  required final pulumi.Input<List<GetTriggerBuildSecret>> secrets,

  /// The location of the source files to build.
  ///
  /// One of 'storageSource' or 'repoSource' must be provided.
  required final pulumi.Input<List<GetTriggerBuildSource>> sources,

  /// The operations to be performed on the workspace.
  required final pulumi.Input<List<GetTriggerBuildStep>> steps,

  /// Substitutions data for Build resource.
  required final pulumi.Input<Map<String, String>> substitutions,

  /// Tags for annotation of a Build. These are not docker tags.
  required final pulumi.Input<List<String>> tags,

  /// Amount of time that this build should be allowed to run, to second granularity.
  /// If this amount of time elapses, work on the build will cease and the build status will be TIMEOUT.
  /// This timeout must be equal to or greater than the sum of the timeouts for build steps within the build.
  /// The expected format is the number of seconds followed by s.
  /// Default time is ten minutes (600s).
  required final pulumi.Input<String> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifacts':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildArtifact>,
            List<Map<String, dynamic>>
          >(
            artifacts,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availableSecrets':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildAvailableSecret>,
            List<Map<String, dynamic>>
          >(
            availableSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildAvailableSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'images': images,
      'logsBucket': logsBucket,
      'options':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildOption>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queueTtl': queueTtl,
      'secrets':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sources':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'steps':
          pulumi.Input.mapInputValue<
            List<GetTriggerBuildStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerBuildStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'substitutions': substitutions,
      'tags': tags,
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifacts: pulumi.decodeInput(
        map['artifacts'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerBuildArtifact.fromMap),
      ),
      availableSecrets: pulumi.decodeInput(
        map['availableSecrets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerBuildAvailableSecret.fromMap,
        ),
      ),
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logsBucket: pulumi.decodeInput(map['logsBucket'], pulumi.decodeString),
      options: pulumi.decodeInput(
        map['options'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerBuildOption.fromMap),
      ),
      queueTtl: pulumi.decodeInput(map['queueTtl'], pulumi.decodeString),
      secrets: pulumi.decodeInput(
        map['secrets'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerBuildSecret.fromMap),
      ),
      sources: pulumi.decodeInput(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, GetTriggerBuildSource.fromMap),
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, GetTriggerBuildStep.fromMap),
      ),
      substitutions: pulumi.decodeInput(
        map['substitutions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}
