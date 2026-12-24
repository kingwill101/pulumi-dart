// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_function_alert.dart';
import 'get_app_spec_function_bitbucket.dart';
import 'get_app_spec_function_cors.dart';
import 'get_app_spec_function_env.dart';
import 'get_app_spec_function_git.dart';
import 'get_app_spec_function_github.dart';
import 'get_app_spec_function_gitlab.dart';
import 'get_app_spec_function_log_destination.dart';
import 'get_app_spec_function_route.dart';

class const GetAppSpecFunction({
  /// Describes an alert policy for the component.
  final pulumi.Input<List<GetAppSpecFunctionAlert>?>? alerts,

  /// A Bitbucket repo to use as component's source. Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set. To read your repo, App Platform must be authorized to access your Bitbucket account. Go to this URL to link App Platform to your Bitbucket account: `https://cloud.digitalocean.com/apps/bitbucket/install`.
  final pulumi.Input<GetAppSpecFunctionBitbucket?>? bitbucket,

  /// The [CORS](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS) policies of the app.
  final pulumi.Input<GetAppSpecFunctionCors?>? cors,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<GetAppSpecFunctionEnv>?>? envs,

  /// A Git repo to use as the component's source. The repository must be able to be cloned without authentication.  Only one of `git`, `github` or `gitlab`  may be set.
  final pulumi.Input<GetAppSpecFunctionGit?>? git,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/github/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecFunctionGithub?>? github,

  /// A Gitlab repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/gitlab/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<GetAppSpecFunctionGitlab?>? gitlab,

  /// Describes a log forwarding destination.
  final pulumi.Input<List<GetAppSpecFunctionLogDestination>?>? logDestinations,

  /// The name of the component.
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<GetAppSpecFunctionRoute>> routes,

  /// An optional path to the working directory to use for the build.
  final pulumi.Input<String?>? sourceDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecFunctionAlert>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecFunctionAlert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecFunctionEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecFunctionEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecFunctionGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      'logDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAppSpecFunctionLogDestination>,
            List<Map<String, dynamic>>
          >(
            logDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecFunctionLogDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'routes':
          pulumi.Input.mapInputValue<
            List<GetAppSpecFunctionRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecFunctionRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceDir': ?sourceDir,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalInput(
        map['alerts'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppSpecFunctionAlert.fromMap),
      ),
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        GetAppSpecFunctionBitbucket.fromMap,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        GetAppSpecFunctionCors.fromMap,
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppSpecFunctionEnv.fromMap),
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        GetAppSpecFunctionGit.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        GetAppSpecFunctionGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        GetAppSpecFunctionGitlab.fromMap,
      ),
      logDestinations: pulumi.decodeOptionalInput(
        map['logDestinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppSpecFunctionLogDestination.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routes: pulumi.decodeInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppSpecFunctionRoute.fromMap),
      ),
      sourceDir: pulumi.decodeOptionalInput(
        map['sourceDir'],
        pulumi.decodeString,
      ),
    );
  }
}
