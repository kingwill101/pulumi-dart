// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_job_alert.dart';
import 'get_app_spec_job_bitbucket.dart';
import 'get_app_spec_job_env.dart';
import 'get_app_spec_job_git.dart';
import 'get_app_spec_job_github.dart';
import 'get_app_spec_job_gitlab.dart';
import 'get_app_spec_job_image.dart';
import 'get_app_spec_job_insights.dart';
import 'get_app_spec_job_log_destination.dart';
import 'get_app_spec_job_termination.dart';

class const GetAppSpecJob({
  /// Describes an alert policy for the component.
  final pulumi.Input<List<GetAppSpecJobAlert>?>? alerts,

  /// A Bitbucket repo to use as component's source. Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set. To read your repo, App Platform must be authorized to access your Bitbucket account. Go to this URL to link App Platform to your Bitbucket account: `https://cloud.digitalocean.com/apps/bitbucket/install`.
  final pulumi.Input<GetAppSpecJobBitbucket?>? bitbucket,

  /// An optional build command to run while building this component from source.
  final pulumi.Input<String?>? buildCommand,

  /// The path to a Dockerfile relative to the root of the repo. If set, overrides usage of buildpacks.
  final pulumi.Input<String?>? dockerfilePath,

  /// An environment slug describing the type of this app.
  final pulumi.Input<String?>? environmentSlug,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<GetAppSpecJobEnv>?>? envs,

  /// A Git repo to use as the component's source. The repository must be able to be cloned without authentication.  Only one of `git`, `github` or `gitlab`  may be set.
  final pulumi.Input<GetAppSpecJobGit?>? git,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/github/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecJobGithub?>? github,

  /// A Gitlab repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/gitlab/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecJobGitlab?>? gitlab,

  /// An image to use as the component's source. Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecJobImage?>? image,

  /// Insights configuration for the component
  final pulumi.Input<GetAppSpecJobInsights?>? insights,

  /// The amount of instances that this component should be scaled to.
  final pulumi.Input<int?>? instanceCount,

  /// The instance size to use for this component.
  final pulumi.Input<String?>? instanceSizeSlug,

  /// The type of job and when it will be run during the deployment process. It may be one of:
  /// - `UNSPECIFIED`: Default job type, will auto-complete to POST_DEPLOY kind.
  /// - `PRE_DEPLOY`: Indicates a job that runs before an app deployment.
  /// - `POST_DEPLOY`: Indicates a job that runs after an app deployment.
  /// - `FAILED_DEPLOY`: Indicates a job that runs after a component fails to deploy.
  final pulumi.Input<String?>? kind,

  /// Describes a log forwarding destination.
  final pulumi.Input<List<GetAppSpecJobLogDestination>?>? logDestinations,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// An optional run command to override the component's default.
  final pulumi.Input<String?>? runCommand,

  /// An optional path to the working directory to use for the build.
  final pulumi.Input<String?>? sourceDir,

  /// Contains a component's termination parameters.
  final pulumi.Input<GetAppSpecJobTermination?>? termination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecJobAlert>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecJobAlert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'buildCommand': ?buildCommand,
      'dockerfilePath': ?dockerfilePath,
      'environmentSlug': ?environmentSlug,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecJobEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<GetAppSpecJobEnv, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'insights':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobInsights,
            Map<String, dynamic>
          >(insights, (value) => value.toMap()),
      'instanceCount': ?instanceCount,
      'instanceSizeSlug': ?instanceSizeSlug,
      'kind': ?kind,
      'logDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecJobLogDestination>,
            List<Map<String, dynamic>>
          >(
            logDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecJobLogDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'runCommand': ?runCommand,
      'sourceDir': ?sourceDir,
      'termination':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecJobTermination,
            Map<String, dynamic>
          >(termination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalInput(
        map['alerts'],
        (value) => pulumi.decodeObjectList(value, GetAppSpecJobAlert.fromMap),
      ),
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        GetAppSpecJobBitbucket.fromMap,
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
        (value) => pulumi.decodeObjectList(value, GetAppSpecJobEnv.fromMap),
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        GetAppSpecJobGit.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        GetAppSpecJobGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        GetAppSpecJobGitlab.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GetAppSpecJobImage.fromMap,
      ),
      insights: pulumi.decodeOptionalObjectInput(
        map['insights'],
        GetAppSpecJobInsights.fromMap,
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceSizeSlug: pulumi.decodeOptionalInput(
        map['instanceSizeSlug'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      logDestinations: pulumi.decodeOptionalInput(
        map['logDestinations'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppSpecJobLogDestination.fromMap),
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
        GetAppSpecJobTermination.fromMap,
      ),
    );
  }
}
