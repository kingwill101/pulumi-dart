// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_static_site_bitbucket.dart';
import 'app_spec_static_site_cors.dart';
import 'app_spec_static_site_env.dart';
import 'app_spec_static_site_git.dart';
import 'app_spec_static_site_github.dart';
import 'app_spec_static_site_gitlab.dart';
import 'app_spec_static_site_route.dart';

class const AppSpecStaticSite({
  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/bitbucket/install). Only one of `git`, `github`, `bitbucket`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecStaticSiteBitbucket?>? bitbucket,

  /// An optional build command to run while building this component from source.
  final pulumi.Input<String?>? buildCommand,

  /// The name of the document to use as the fallback for any requests to documents that are not found when serving this static site.
  final pulumi.Input<String?>? catchallDocument,

  /// The [CORS](https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS) policies of the app.
  final pulumi.Input<AppSpecStaticSiteCors?>? cors,

  /// The path to a Dockerfile relative to the root of the repo. If set, overrides usage of buildpacks.
  final pulumi.Input<String?>? dockerfilePath,

  /// An environment slug describing the type of this app.
  final pulumi.Input<String?>? environmentSlug,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<AppSpecStaticSiteEnv>?>? envs,

  /// The name of the error document to use when serving this static site.
  final pulumi.Input<String?>? errorDocument,

  /// A Git repo to use as the component's source. The repository must be able to be cloned without authentication. Only one of `git`, `github` or `gitlab` may be set.
  final pulumi.Input<AppSpecStaticSiteGit?>? git,

  /// A GitHub repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/github/install). Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecStaticSiteGithub?>? github,

  /// A Gitlab repo to use as the component's source. DigitalOcean App Platform must have [access to the repository](https://cloud.digitalocean.com/apps/gitlab/install). Only one of `git`, `github`, `gitlab`, or `image` may be set.
  final pulumi.Input<AppSpecStaticSiteGitlab?>? gitlab,

  /// The name of the index document to use when serving this static site.
  final pulumi.Input<String?>? indexDocument,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// An optional path to where the built assets will be located, relative to the build context. If not set, App Platform will automatically scan for these directory names: `_static`, `dist`, `public`.
  final pulumi.Input<String?>? outputDir,

  /// An HTTP paths that should be routed to this component.
  final pulumi.Input<List<AppSpecStaticSiteRoute>?>? routes,

  /// An optional path to the working directory to use for the build.
  final pulumi.Input<String?>? sourceDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitbucket':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecStaticSiteBitbucket,
            Map<String, dynamic>
          >(bitbucket, (value) => value.toMap()),
      'buildCommand': ?buildCommand,
      'catchallDocument': ?catchallDocument,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecStaticSiteCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'dockerfilePath': ?dockerfilePath,
      'environmentSlug': ?environmentSlug,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecStaticSiteEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecStaticSiteEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errorDocument': ?errorDocument,
      'git':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecStaticSiteGit,
            Map<String, dynamic>
          >(git, (value) => value.toMap()),
      'github':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecStaticSiteGithub,
            Map<String, dynamic>
          >(github, (value) => value.toMap()),
      'gitlab':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecStaticSiteGitlab,
            Map<String, dynamic>
          >(gitlab, (value) => value.toMap()),
      'indexDocument': ?indexDocument,
      'name': name,
      'outputDir': ?outputDir,
      'routes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecStaticSiteRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecStaticSiteRoute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceDir': ?sourceDir,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitbucket: pulumi.decodeOptionalObjectInput(
        map['bitbucket'],
        AppSpecStaticSiteBitbucket.fromMap,
      ),
      buildCommand: pulumi.decodeOptionalInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      catchallDocument: pulumi.decodeOptionalInput(
        map['catchallDocument'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        AppSpecStaticSiteCors.fromMap,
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
        (value) => pulumi.decodeObjectList(value, AppSpecStaticSiteEnv.fromMap),
      ),
      errorDocument: pulumi.decodeOptionalInput(
        map['errorDocument'],
        pulumi.decodeString,
      ),
      git: pulumi.decodeOptionalObjectInput(
        map['git'],
        AppSpecStaticSiteGit.fromMap,
      ),
      github: pulumi.decodeOptionalObjectInput(
        map['github'],
        AppSpecStaticSiteGithub.fromMap,
      ),
      gitlab: pulumi.decodeOptionalObjectInput(
        map['gitlab'],
        AppSpecStaticSiteGitlab.fromMap,
      ),
      indexDocument: pulumi.decodeOptionalInput(
        map['indexDocument'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      outputDir: pulumi.decodeOptionalInput(
        map['outputDir'],
        pulumi.decodeString,
      ),
      routes: pulumi.decodeOptionalInput(
        map['routes'],
        (value) =>
            pulumi.decodeObjectList(value, AppSpecStaticSiteRoute.fromMap),
      ),
      sourceDir: pulumi.decodeOptionalInput(
        map['sourceDir'],
        pulumi.decodeString,
      ),
    );
  }
}
