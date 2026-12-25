import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Site resources.
class const SiteState({
  /// The site framework adapter.
  final pulumi.Input<String?>? adapter,

  /// Whether Appwrite Cloud injects its analytics tracker into pages served on the site's production domains. Turning it on links the site to an analytics property named after it, created on first use, and needs the analytics.write scope as well as sites.write; the pageviews and events it records are billed as analytics usage. Turning it off keeps the property and its data. Left unset, the setting is not managed. Appwrite Cloud only: Community Edition always reports false and cannot turn it on.
  final pulumi.Input<bool?>? analytics,

  /// The build command used to build the site.
  final pulumi.Input<String?>? buildCommand,

  /// The build runtime (e.g. node-22).
  final pulumi.Input<String?>? buildRuntime,

  /// Machine specification for deployment builds.
  final pulumi.Input<String?>? buildSpecification,

  /// The site creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The active deployment ID.
  final pulumi.Input<String?>? deploymentId,

  /// How many days to keep non-active deployments before automatic deletion.
  final pulumi.Input<int?>? deploymentRetention,

  /// Whether the site is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// Name of fallback file to use instead of 404 page. If null, Appwrite 404 page will be displayed.
  final pulumi.Input<String?>? fallbackFile,

  /// The site framework (e.g. nextjs, nuxt, sveltekit, astro, remix, analog, flutter, react, vue, vite, other).
  final pulumi.Input<String?>? framework,

  /// The install command used to install site dependencies.
  final pulumi.Input<String?>? installCommand,

  /// VCS (Version Control System) installation ID.
  final pulumi.Input<String?>? installationId,

  /// Whether request logs are enabled. Defaults to true.
  final pulumi.Input<bool?>? logging,

  /// The site name.
  final pulumi.Input<String?>? name,

  /// The directory where the site build output is located.
  final pulumi.Input<String?>? outputDirectory,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// VCS (Version Control System) branch name.
  final pulumi.Input<String?>? providerBranch,

  /// VCS (Version Control System) repository ID.
  final pulumi.Input<String?>? providerRepositoryId,

  /// Path to site in VCS repository.
  final pulumi.Input<String?>? providerRootDirectory,

  /// Whether VCS silent mode is enabled (no comments on pull requests).
  final pulumi.Input<bool?>? providerSilentMode,

  /// Machine specification for SSR executions.
  final pulumi.Input<String?>? runtimeSpecification,

  /// The site ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? siteId,

  /// Custom command to use when starting the site runtime.
  final pulumi.Input<String?>? startCommand,

  /// Site request timeout in seconds. Defaults to 15.
  final pulumi.Input<int?>? timeout,

  /// The site last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adapter': ?adapter,
      'analytics': ?analytics,
      'buildCommand': ?buildCommand,
      'buildRuntime': ?buildRuntime,
      'buildSpecification': ?buildSpecification,
      'createdAt': ?createdAt,
      'deploymentId': ?deploymentId,
      'deploymentRetention': ?deploymentRetention,
      'enabled': ?enabled,
      'fallbackFile': ?fallbackFile,
      'framework': ?framework,
      'installCommand': ?installCommand,
      'installationId': ?installationId,
      'logging': ?logging,
      'name': ?name,
      'outputDirectory': ?outputDirectory,
      'projectId': ?projectId,
      'providerBranch': ?providerBranch,
      'providerRepositoryId': ?providerRepositoryId,
      'providerRootDirectory': ?providerRootDirectory,
      'providerSilentMode': ?providerSilentMode,
      'runtimeSpecification': ?runtimeSpecification,
      'siteId': ?siteId,
      'startCommand': ?startCommand,
      'timeout': ?timeout,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adapter: pulumi.decodeOptionalInput(map['adapter'], pulumi.decodeString),
      analytics: pulumi.decodeOptionalInput(
        map['analytics'],
        pulumi.decodeBool,
      ),
      buildCommand: pulumi.decodeOptionalInput(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      buildRuntime: pulumi.decodeOptionalInput(
        map['buildRuntime'],
        pulumi.decodeString,
      ),
      buildSpecification: pulumi.decodeOptionalInput(
        map['buildSpecification'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      deploymentRetention: pulumi.decodeOptionalInput(
        map['deploymentRetention'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      fallbackFile: pulumi.decodeOptionalInput(
        map['fallbackFile'],
        pulumi.decodeString,
      ),
      framework: pulumi.decodeOptionalInput(
        map['framework'],
        pulumi.decodeString,
      ),
      installCommand: pulumi.decodeOptionalInput(
        map['installCommand'],
        pulumi.decodeString,
      ),
      installationId: pulumi.decodeOptionalInput(
        map['installationId'],
        pulumi.decodeString,
      ),
      logging: pulumi.decodeOptionalInput(map['logging'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputDirectory: pulumi.decodeOptionalInput(
        map['outputDirectory'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      providerBranch: pulumi.decodeOptionalInput(
        map['providerBranch'],
        pulumi.decodeString,
      ),
      providerRepositoryId: pulumi.decodeOptionalInput(
        map['providerRepositoryId'],
        pulumi.decodeString,
      ),
      providerRootDirectory: pulumi.decodeOptionalInput(
        map['providerRootDirectory'],
        pulumi.decodeString,
      ),
      providerSilentMode: pulumi.decodeOptionalInput(
        map['providerSilentMode'],
        pulumi.decodeBool,
      ),
      runtimeSpecification: pulumi.decodeOptionalInput(
        map['runtimeSpecification'],
        pulumi.decodeString,
      ),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
      startCommand: pulumi.decodeOptionalInput(
        map['startCommand'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
