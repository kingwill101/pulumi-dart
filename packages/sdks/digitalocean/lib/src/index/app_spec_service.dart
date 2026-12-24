// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_service_alert.dart';
import 'app_spec_service_autoscaling.dart';
import 'app_spec_service_bitbucket.dart';
import 'app_spec_service_cors.dart';
import 'app_spec_service_env.dart';
import 'app_spec_service_git.dart';
import 'app_spec_service_github.dart';
import 'app_spec_service_gitlab.dart';
import 'app_spec_service_health_check.dart';
import 'app_spec_service_image.dart';
import 'app_spec_service_insights.dart';
import 'app_spec_service_liveness_health_check.dart';
import 'app_spec_service_log_destination.dart';
import 'app_spec_service_route.dart';
import 'app_spec_service_termination.dart';

class const AppSpecService({
  /// Describes an alert policy for the component.
  final pulumi.Input<List<AppSpecServiceAlert>?>? alerts,

  /// Configuration for automatically scaling this component based on metrics.
  final pulumi.Input<AppSpecServiceAutoscaling?>? autoscaling,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/bitbucket/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecServiceBitbucket?>? bitbucket,

  /// An optional build command to run while building this component from source.
  final pulumi.Input<String?>? buildCommand,

  /// The [CORS](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS) policies of the app.
  final pulumi.Input<AppSpecServiceCors?>? cors,

  /// The path to a Dockerfile relative to the root of the repo. If set, overrides usage of buildpacks.
  final pulumi.Input<String?>? dockerfilePath,

  /// An environment slug describing the type of this app.
  final pulumi.Input<String?>? environmentSlug,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<AppSpecServiceEnv>?>? envs,

  /// A Git repo to use as the component's source. The repository must be able to be cloned without authentication. Only one of `git`, `github` or `gitlab` may be set.
  final pulumi.Input<AppSpecServiceGit?>? git,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/github/install). Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecServiceGithub?>? github,

  /// A Gitlab repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/gitlab/install). Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecServiceGitlab?>? gitlab,

  /// A health check to determine the availability of this component.
  final pulumi.Input<AppSpecServiceHealthCheck?>? healthCheck,

  /// The internal port on which this service's run command will listen.
  final pulumi.Input<int?>? httpPort,

  /// An image to use as the component's source. Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecServiceImage?>? image,

  /// Insights configuration for the component.
  final pulumi.Input<AppSpecServiceInsights?>? insights,

  /// The amount of instances that this component should be scaled to.
  final pulumi.Input<int?>? instanceCount,

  /// The instance size to use for this component. This determines the plan (basic or professional) and the available CPU and memory. The list of available instance sizes can be [found with the API](https://docs.digitalocean.com/reference/api/digitalocean/#tag/Apps/operation/apps_list_instanceSizes) or using the [doctl CLI](https://docs.digitalocean.com/reference/doctl/) (`doctl apps tier instance-size list`). Default: `basic-xxs`
  final pulumi.Input<String?>? instanceSizeSlug,

  /// A list of ports on which this service will listen for internal traffic.
  final pulumi.Input<List<int>?>? internalPorts,

  /// A liveness health check to determine if the worker should be restarted. Workers do not accept inbound traffic, so only HTTP liveness probes are supported (TCP is not).
  final pulumi.Input<AppSpecServiceLivenessHealthCheck?>? livenessHealthCheck,

  /// Describes a log forwarding destination.
  final pulumi.Input<List<AppSpecServiceLogDestination>?>? logDestinations,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// An HTTP paths that should be routed to this component.
  final pulumi.Input<List<AppSpecServiceRoute>?>? routes,

  /// An optional run command to override the component's default.
  final pulumi.Input<String?>? runCommand,

  /// An optional path to the working directory to use for the build.
  final pulumi.Input<String?>? sourceDir,

  /// Contains a component's termination parameters.
  final pulumi.Input<AppSpecServiceTermination?>? termination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecServiceAlert>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecServiceAlert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'buildCommand': ?buildCommand,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'dockerfilePath': ?dockerfilePath,
      'environmentSlug': ?environmentSlug,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecServiceEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecServiceEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'httpPort': ?httpPort,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'insights':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceInsights,
            Map<String, dynamic>
          >(insights, (value) => value.toMap()),
      'instanceCount': ?instanceCount,
      'instanceSizeSlug': ?instanceSizeSlug,
      'internalPorts': ?internalPorts,
      'livenessHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceLivenessHealthCheck,
            Map<String, dynamic>
          >(livenessHealthCheck, (value) => value.toMap()),
      'logDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecServiceLogDestination>,
            List<Map<String, dynamic>>
          >(
            logDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecServiceLogDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecServiceRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecServiceRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runCommand': ?runCommand,
      'sourceDir': ?sourceDir,
      'termination':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecServiceTermination,
            Map<String, dynamic>
          >(termination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalInput(
        map['alerts'],
        (value) => pulumi.decodeObjectList(value, AppSpecServiceAlert.fromMap),
      ),
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        AppSpecServiceAutoscaling.fromMap,
      ),
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        AppSpecServiceBitbucket.fromMap,
      ),
      buildCommand: pulumi.decodeOptionalInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        AppSpecServiceCors.fromMap,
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
        (value) => pulumi.decodeObjectList(value, AppSpecServiceEnv.fromMap),
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        AppSpecServiceGit.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        AppSpecServiceGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        AppSpecServiceGitlab.fromMap,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        AppSpecServiceHealthCheck.fromMap,
      ),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        AppSpecServiceImage.fromMap,
      ),
      insights: pulumi.decodeOptionalObjectInput(
        map['insights'],
        AppSpecServiceInsights.fromMap,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceSizeSlug: pulumi.decodeOptionalInput(
        map['instanceSizeSlug'],
        pulumi.decodeString,
      ),
      internalPorts: pulumi.decodeOptionalInput(
        map['internalPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      livenessHealthCheck: pulumi.decodeOptionalObjectInput(
        map['livenessHealthCheck'],
        AppSpecServiceLivenessHealthCheck.fromMap,
      ),
      logDestinations: pulumi.decodeOptionalInput(
        map['logDestinations'],
        (value) => pulumi.decodeObjectList(
          value,
          AppSpecServiceLogDestination.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, AppSpecServiceRoute.fromMap),
      ),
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
        AppSpecServiceTermination.fromMap,
      ),
    );
  }
}
