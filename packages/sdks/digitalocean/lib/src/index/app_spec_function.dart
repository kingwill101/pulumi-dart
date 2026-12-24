// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_function_alert.dart';
import 'app_spec_function_bitbucket.dart';
import 'app_spec_function_cors.dart';
import 'app_spec_function_env.dart';
import 'app_spec_function_git.dart';
import 'app_spec_function_github.dart';
import 'app_spec_function_gitlab.dart';
import 'app_spec_function_log_destination.dart';
import 'app_spec_function_route.dart';

class const AppSpecFunction({
  /// Describes an alert policy for the component.
  final pulumi.Input<List<AppSpecFunctionAlert>?>? alerts,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/bitbucket/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecFunctionBitbucket?>? bitbucket,

  /// The [CORS](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS) policies of the app.
  final pulumi.Input<AppSpecFunctionCors?>? cors,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<AppSpecFunctionEnv>?>? envs,

  /// A Git repo to use as the component's source. The repository must be able to be cloned without authentication. Only one of `git`, `github` or `gitlab` may be set.
  final pulumi.Input<AppSpecFunctionGit?>? git,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/github/install). Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecFunctionGithub?>? github,

  /// A Gitlab repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/gitlab/install). Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecFunctionGitlab?>? gitlab,

  /// Describes a log forwarding destination.
  final pulumi.Input<List<AppSpecFunctionLogDestination>?>? logDestinations,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// An HTTP paths that should be routed to this component.
  final pulumi.Input<List<AppSpecFunctionRoute>?>? routes,

  /// An optional path to the working directory to use for the build.
  final pulumi.Input<String?>? sourceDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecFunctionAlert>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecFunctionAlert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecFunctionEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecFunctionEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecFunctionGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      'logDestinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecFunctionLogDestination>,
            List<Map<String, dynamic>>
          >(
            logDestinations,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecFunctionLogDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecFunctionRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecFunctionRoute,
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
        (value) => pulumi.decodeObjectList(value, AppSpecFunctionAlert.fromMap),
      ),
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        AppSpecFunctionBitbucket.fromMap,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        AppSpecFunctionCors.fromMap,
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(value, AppSpecFunctionEnv.fromMap),
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        AppSpecFunctionGit.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        AppSpecFunctionGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        AppSpecFunctionGitlab.fromMap,
      ),
      logDestinations: pulumi.decodeOptionalInput(
        map['logDestinations'],
        (value) => pulumi.decodeObjectList(
          value,
          AppSpecFunctionLogDestination.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, AppSpecFunctionRoute.fromMap),
      ),
      sourceDir: pulumi.decodeOptionalInput(
        map['sourceDir'],
        pulumi.decodeString,
      ),
    );
  }
}
