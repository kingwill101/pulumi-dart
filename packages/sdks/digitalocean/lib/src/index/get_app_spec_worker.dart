// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_worker_alert.dart';
import 'get_app_spec_worker_autoscaling.dart';
import 'get_app_spec_worker_bitbucket.dart';
import 'get_app_spec_worker_env.dart';
import 'get_app_spec_worker_git.dart';
import 'get_app_spec_worker_github.dart';
import 'get_app_spec_worker_gitlab.dart';
import 'get_app_spec_worker_image.dart';
import 'get_app_spec_worker_insights.dart';
import 'get_app_spec_worker_liveness_health_check.dart';
import 'get_app_spec_worker_log_destination.dart';
import 'get_app_spec_worker_termination.dart';

class const GetAppSpecWorker({
  /// Describes an alert policy for the component.
  final pulumi.Input<List<GetAppSpecWorkerAlert>?>? alerts,

  /// Configuration for automatically scaling this component based on metrics.
  final pulumi.Input<GetAppSpecWorkerAutoscaling?>? autoscaling,

  /// A Bitbucket repo to use as component's source. Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set. To read your repo, App Platform must be authorized to access your Bitbucket account. Go to this URL to link App Platform to your Bitbucket account: `https://cloud.digitalocean.com/apps/bitbucket/install`.
  final pulumi.Input<GetAppSpecWorkerBitbucket?>? bitbucket,

  /// An optional build command to run while building this component from source.
  final pulumi.Input<String?>? buildCommand,

  /// The path to a Dockerfile relative to the root of the repo. If set, overrides usage of buildpacks.
  final pulumi.Input<String?>? dockerfilePath,

  /// An environment slug describing the type of this app.
  final pulumi.Input<String?>? environmentSlug,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<GetAppSpecWorkerEnv>?>? envs,

  /// A Git repo to use as the component's source. The repository must be able to be cloned without authentication.  Only one of `git`, `github` or `gitlab`  may be set.
  final pulumi.Input<GetAppSpecWorkerGit?>? git,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/github/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecWorkerGithub?>? github,

  /// A Gitlab repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/gitlab/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecWorkerGitlab?>? gitlab,

  /// An image to use as the component's source. Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecWorkerImage?>? image,

  /// Insights configuration for the component
  final pulumi.Input<GetAppSpecWorkerInsights?>? insights,

  /// The amount of instances that this component should be scaled to.
  final pulumi.Input<int?>? instanceCount,

  /// The instance size to use for this component.
  final pulumi.Input<String?>? instanceSizeSlug,
  final pulumi.Input<GetAppSpecWorkerLivenessHealthCheck?>? livenessHealthCheck,

  /// Describes a log forwarding destination.
  final pulumi.Input<List<GetAppSpecWorkerLogDestination>?>? logDestinations,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// An optional run command to override the component's default.
  final pulumi.Input<String?>? runCommand,

  /// An optional path to the working directory to use for the build.
  final pulumi.Input<String?>? sourceDir,

  /// Contains a component's termination parameters.
  final pulumi.Input<GetAppSpecWorkerTermination?>? termination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecWorkerAlert>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecWorkerAlert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'buildCommand': ?buildCommand,
      'dockerfilePath': ?dockerfilePath,
      'environmentSlug': ?environmentSlug,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecWorkerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecWorkerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'insights':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerInsights,
            Map<String, dynamic>
          >(insights, (value) => value.toMap()),
      'instanceCount': ?instanceCount,
      'instanceSizeSlug': ?instanceSizeSlug,
      'livenessHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerLivenessHealthCheck,
            Map<String, dynamic>
          >(livenessHealthCheck, (value) => value.toMap()),
      'logDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecWorkerLogDestination>,
            List<Map<String, dynamic>>
          >(
            logDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecWorkerLogDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'runCommand': ?runCommand,
      'sourceDir': ?sourceDir,
      'termination':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerTermination,
            Map<String, dynamic>
          >(termination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalInput(
        map['alerts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppSpecWorkerAlert.fromMap),
      ),
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        GetAppSpecWorkerAutoscaling.fromMap,
      ),
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        GetAppSpecWorkerBitbucket.fromMap,
      ),
      buildCommand: pulumi.decodeOptionalInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      dockerfilePath: pulumi.decodeOptionalInput(
        map['dockerfilePath'],
        pulumi.decodeString,
      ),
      environmentSlug: pulumi.decodeOptionalInput(
        map['environmentSlug'],
        pulumi.decodeString,
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(value, GetAppSpecWorkerEnv.fromMap),
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        GetAppSpecWorkerGit.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        GetAppSpecWorkerGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        GetAppSpecWorkerGitlab.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GetAppSpecWorkerImage.fromMap,
      ),
      insights: pulumi.decodeOptionalObjectInput(
        map['insights'],
        GetAppSpecWorkerInsights.fromMap,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceSizeSlug: pulumi.decodeOptionalInput(
        map['instanceSizeSlug'],
        pulumi.decodeString,
      ),
      livenessHealthCheck: pulumi.decodeOptionalObjectInput(
        map['livenessHealthCheck'],
        GetAppSpecWorkerLivenessHealthCheck.fromMap,
      ),
      logDestinations: pulumi.decodeOptionalInput(
        map['logDestinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppSpecWorkerLogDestination.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      runCommand: pulumi.decodeOptionalInput(
        map['runCommand'],
        pulumi.decodeString,
      ),
      sourceDir: pulumi.decodeOptionalInput(
        map['sourceDir'],
        pulumi.decodeString,
      ),
      termination: pulumi.decodeOptionalObjectInput(
        map['termination'],
        GetAppSpecWorkerTermination.fromMap,
      ),
    );
  }
}
