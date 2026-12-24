// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_worker_alert.dart';
import 'app_spec_worker_autoscaling.dart';
import 'app_spec_worker_bitbucket.dart';
import 'app_spec_worker_env.dart';
import 'app_spec_worker_git.dart';
import 'app_spec_worker_github.dart';
import 'app_spec_worker_gitlab.dart';
import 'app_spec_worker_image.dart';
import 'app_spec_worker_insights.dart';
import 'app_spec_worker_liveness_health_check.dart';
import 'app_spec_worker_log_destination.dart';
import 'app_spec_worker_termination.dart';

class const AppSpecWorker({
  /// Describes an alert policy for the component.
  final pulumi.Input<List<AppSpecWorkerAlert>?>? alerts,

  /// Configuration for automatically scaling this component based on metrics.
  final pulumi.Input<AppSpecWorkerAutoscaling?>? autoscaling,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/bitbucket/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecWorkerBitbucket?>? bitbucket,

  /// An optional build command to run while building this component from source.
  final pulumi.Input<String?>? buildCommand,

  /// The path to a Dockerfile relative to the root of the repo. If set, overrides usage of buildpacks.
  final pulumi.Input<String?>? dockerfilePath,

  /// An environment slug describing the type of this app.
  final pulumi.Input<String?>? environmentSlug,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<AppSpecWorkerEnv>?>? envs,

  /// A Git repo to use as the component's source. The repository must be able to be cloned without authentication. Only one of `git`, `github` or `gitlab` may be set.
  final pulumi.Input<AppSpecWorkerGit?>? git,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/github/install). Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecWorkerGithub?>? github,

  /// A Gitlab repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/gitlab/install). Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecWorkerGitlab?>? gitlab,

  /// An image to use as the component's source. Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecWorkerImage?>? image,

  /// Insights configuration for the component.
  final pulumi.Input<AppSpecWorkerInsights?>? insights,

  /// The amount of instances that this component should be scaled to.
  final pulumi.Input<int?>? instanceCount,

  /// The instance size to use for this component. This determines the plan (basic or professional) and the available CPU and memory. The list of available instance sizes can be [found with the API](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Apps/operation/apps_list_instanceSizes) or using the [doctl CLI](https://docs.digitalocean.com/reference/doctl/) (`doctl apps tier instance-size list`). Default: `basic-xxs`
  final pulumi.Input<String?>? instanceSizeSlug,

  /// A liveness health check to determine if the worker should be restarted. Workers do not accept inbound traffic, so only HTTP liveness probes are supported (TCP is not).
  final pulumi.Input<AppSpecWorkerLivenessHealthCheck?>? livenessHealthCheck,

  /// Describes a log forwarding destination.
  final pulumi.Input<List<AppSpecWorkerLogDestination>?>? logDestinations,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// An optional run command to override the component's default.
  final pulumi.Input<String?>? runCommand,

  /// An optional path to the working directory to use for the build.
  final pulumi.Input<String?>? sourceDir,

  /// Contains a component's termination parameters.
  final pulumi.Input<AppSpecWorkerTermination?>? termination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecWorkerAlert>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecWorkerAlert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'buildCommand': ?buildCommand,
      'dockerfilePath': ?dockerfilePath,
      'environmentSlug': ?environmentSlug,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecWorkerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<AppSpecWorkerEnv, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'insights':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerInsights,
            Map<String, dynamic>
          >(insights, (value) => value.toMap()),
      'instanceCount': ?instanceCount,
      'instanceSizeSlug': ?instanceSizeSlug,
      'livenessHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerLivenessHealthCheck,
            Map<String, dynamic>
          >(livenessHealthCheck, (value) => value.toMap()),
      'logDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecWorkerLogDestination>,
            List<Map<String, dynamic>>
          >(
            logDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecWorkerLogDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'runCommand': ?runCommand,
      'sourceDir': ?sourceDir,
      'termination':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecWorkerTermination,
            Map<String, dynamic>
          >(termination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalInput(
        map['alerts'],
        (value) => pulumi.decodeObjectList(value, AppSpecWorkerAlert.fromMap),
      ),
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        AppSpecWorkerAutoscaling.fromMap,
      ),
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        AppSpecWorkerBitbucket.fromMap,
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
        (value) => pulumi.decodeObjectList(value, AppSpecWorkerEnv.fromMap),
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        AppSpecWorkerGit.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        AppSpecWorkerGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        AppSpecWorkerGitlab.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        AppSpecWorkerImage.fromMap,
      ),
      insights: pulumi.decodeOptionalObjectInput(
        map['insights'],
        AppSpecWorkerInsights.fromMap,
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
        AppSpecWorkerLivenessHealthCheck.fromMap,
      ),
      logDestinations: pulumi.decodeOptionalInput(
        map['logDestinations'],
        (value) =>
            pulumi.decodeObjectList(value, AppSpecWorkerLogDestination.fromMap),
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
        AppSpecWorkerTermination.fromMap,
      ),
    );
  }
}
