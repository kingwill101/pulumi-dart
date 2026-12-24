// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_service_alert.dart';
import 'get_app_spec_service_autoscaling.dart';
import 'get_app_spec_service_bitbucket.dart';
import 'get_app_spec_service_cors.dart';
import 'get_app_spec_service_env.dart';
import 'get_app_spec_service_git.dart';
import 'get_app_spec_service_github.dart';
import 'get_app_spec_service_gitlab.dart';
import 'get_app_spec_service_health_check.dart';
import 'get_app_spec_service_image.dart';
import 'get_app_spec_service_insights.dart';
import 'get_app_spec_service_liveness_health_check.dart';
import 'get_app_spec_service_log_destination.dart';
import 'get_app_spec_service_route.dart';
import 'get_app_spec_service_termination.dart';

class const GetAppSpecService({
  /// Describes an alert policy for the component.
  final pulumi.Input<List<GetAppSpecServiceAlert>?>? alerts,

  /// Configuration for automatically scaling this component based on metrics.
  final pulumi.Input<GetAppSpecServiceAutoscaling?>? autoscaling,

  /// A Bitbucket repo to use as component's source. Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set. To read your repo, App Platform must be authorized to access your Bitbucket account. Go to this URL to link App Platform to your Bitbucket account: `https://cloud.digitalocean.com/apps/bitbucket/install`.
  final pulumi.Input<GetAppSpecServiceBitbucket?>? bitbucket,

  /// An optional build command to run while building this component from source.
  final pulumi.Input<String?>? buildCommand,

  /// The [CORS](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS) policies of the app.
  final pulumi.Input<GetAppSpecServiceCors?>? cors,

  /// The path to a Dockerfile relative to the root of the repo. If set, overrides usage of buildpacks.
  final pulumi.Input<String?>? dockerfilePath,

  /// An environment slug describing the type of this app.
  final pulumi.Input<String?>? environmentSlug,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<GetAppSpecServiceEnv>?>? envs,

  /// A Git repo to use as the component's source. The repository must be able to be cloned without authentication.  Only one of `git`, `github` or `gitlab`  may be set.
  final pulumi.Input<GetAppSpecServiceGit?>? git,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/github/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecServiceGithub?>? github,

  /// A Gitlab repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/gitlab/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecServiceGitlab?>? gitlab,

  /// A health check to determine the availability of this component.
  final pulumi.Input<GetAppSpecServiceHealthCheck?>? healthCheck,

  /// The internal port on which this service's run command will listen.
  required final pulumi.Input<int> httpPort,

  /// An image to use as the component's source. Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecServiceImage?>? image,

  /// Insights configuration for the component
  final pulumi.Input<GetAppSpecServiceInsights?>? insights,

  /// The amount of instances that this component should be scaled to.
  final pulumi.Input<int?>? instanceCount,

  /// The instance size to use for this component.
  final pulumi.Input<String?>? instanceSizeSlug,

  /// A list of ports on which this service will listen for internal traffic.
  required final pulumi.Input<List<int>> internalPorts,
  final pulumi.Input<GetAppSpecServiceLivenessHealthCheck?>?
  livenessHealthCheck,

  /// Describes a log forwarding destination.
  final pulumi.Input<List<GetAppSpecServiceLogDestination>?>? logDestinations,

  /// The name of the component.
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<GetAppSpecServiceRoute>> routes,

  /// An optional run command to override the component's default.
  final pulumi.Input<String?>? runCommand,

  /// An optional path to the working directory to use for the build.
  final pulumi.Input<String?>? sourceDir,

  /// Contains a component's termination parameters.
  final pulumi.Input<GetAppSpecServiceTermination?>? termination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecServiceAlert>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecServiceAlert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'buildCommand': ?buildCommand,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'dockerfilePath': ?dockerfilePath,
      'environmentSlug': ?environmentSlug,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecServiceEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecServiceEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'httpPort': httpPort,
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'insights':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceInsights,
            Map<String, dynamic>
          >(insights, (value) => value.toMap()),
      'instanceCount': ?instanceCount,
      'instanceSizeSlug': ?instanceSizeSlug,
      'internalPorts': internalPorts,
      'livenessHealthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceLivenessHealthCheck,
            Map<String, dynamic>
          >(livenessHealthCheck, (value) => value.toMap()),
      'logDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecServiceLogDestination>,
            List<Map<String, dynamic>>
          >(
            logDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecServiceLogDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'routes':
          pulumi.Input.mapInputValue<
            List<GetAppSpecServiceRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecServiceRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runCommand': ?runCommand,
      'sourceDir': ?sourceDir,
      'termination':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceTermination,
            Map<String, dynamic>
          >(termination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalInput(
        map['alerts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppSpecServiceAlert.fromMap),
      ),
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        GetAppSpecServiceAutoscaling.fromMap,
      ),
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        GetAppSpecServiceBitbucket.fromMap,
      ),
      buildCommand: pulumi.decodeOptionalInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        GetAppSpecServiceCors.fromMap,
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
        (value) => pulumi.decodeObjectList(value, GetAppSpecServiceEnv.fromMap),
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        GetAppSpecServiceGit.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        GetAppSpecServiceGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        GetAppSpecServiceGitlab.fromMap,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        GetAppSpecServiceHealthCheck.fromMap,
      ),
      httpPort: pulumi.decodeInput(map['httpPort'], pulumi.decodeInt),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GetAppSpecServiceImage.fromMap,
      ),
      insights: pulumi.decodeOptionalObjectInput(
        map['insights'],
        GetAppSpecServiceInsights.fromMap,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceSizeSlug: pulumi.decodeOptionalInput(
        map['instanceSizeSlug'],
        pulumi.decodeString,
      ),
      internalPorts: pulumi.decodeInput(
        map['internalPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      livenessHealthCheck: pulumi.decodeOptionalObjectInput(
        map['livenessHealthCheck'],
        GetAppSpecServiceLivenessHealthCheck.fromMap,
      ),
      logDestinations: pulumi.decodeOptionalInput(
        map['logDestinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppSpecServiceLogDestination.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routes: pulumi.decodeInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppSpecServiceRoute.fromMap),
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
        GetAppSpecServiceTermination.fromMap,
      ),
    );
  }
}
