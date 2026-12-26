import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_args.dart';
import 'site_state.dart';

class Site extends pulumi.CustomResource {
  /// The site framework adapter.
  late final pulumi.Output<String> adapter;

  /// Whether Appwrite Cloud injects its analytics tracker into pages served on the site's production domains. Turning it on links the site to an analytics property named after it, created on first use, and needs the analytics.write scope as well as sites.write; the pageviews and events it records are billed as analytics usage. Turning it off keeps the property and its data. Left unset, the setting is not managed. Appwrite Cloud only: Community Edition always reports false and cannot turn it on.
  late final pulumi.Output<bool> analytics;

  /// The build command used to build the site.
  late final pulumi.Output<String?> buildCommand;

  /// The build runtime (e.g. node-22).
  late final pulumi.Output<String> buildRuntime;

  /// Machine specification for deployment builds.
  late final pulumi.Output<String> buildSpecification;

  /// The site creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The active deployment ID.
  late final pulumi.Output<String> deploymentId;

  /// How many days to keep non-active deployments before automatic deletion.
  late final pulumi.Output<int?> deploymentRetention;

  /// Whether the site is enabled. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// Name of fallback file to use instead of 404 page. If null, Appwrite 404 page will be displayed.
  late final pulumi.Output<String?> fallbackFile;

  /// The site framework (e.g. nextjs, nuxt, sveltekit, astro, remix, analog, flutter, react, vue, vite, other).
  late final pulumi.Output<String> framework;

  /// The install command used to install site dependencies.
  late final pulumi.Output<String?> installCommand;

  /// VCS (Version Control System) installation ID.
  late final pulumi.Output<String?> installationId;

  /// Whether request logs are enabled. Defaults to true.
  late final pulumi.Output<bool> logging;

  /// The site name.
  late final pulumi.Output<String> name;

  /// The directory where the site build output is located.
  late final pulumi.Output<String?> outputDirectory;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// VCS (Version Control System) branch name.
  late final pulumi.Output<String?> providerBranch;

  /// VCS (Version Control System) repository ID.
  late final pulumi.Output<String?> providerRepositoryId;

  /// Path to site in VCS repository.
  late final pulumi.Output<String?> providerRootDirectory;

  /// Whether VCS silent mode is enabled (no comments on pull requests).
  late final pulumi.Output<bool?> providerSilentMode;

  /// Machine specification for SSR executions.
  late final pulumi.Output<String> runtimeSpecification;

  /// The site ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> siteId;

  /// Custom command to use when starting the site runtime.
  late final pulumi.Output<String?> startCommand;

  /// Site request timeout in seconds. Defaults to 15.
  late final pulumi.Output<int> timeout;

  /// The site last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [Site].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Site]. {@macro pulumi_index_site_site_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Site(String name, {SiteArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'appwrite:index/site:Site',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(
          version: '2.9.1',
          pluginDownloadURL:
              'github://api.github.com/kingwill101/pulumi-appwrite',
        ).merge(options),
      ) {
    adapter = registerOutput<String>('adapter');
    analytics = registerOutput<bool>('analytics');
    buildCommand = registerOutput<String?>('buildCommand');
    buildRuntime = registerOutput<String>('buildRuntime');
    buildSpecification = registerOutput<String>('buildSpecification');
    createdAt = registerOutput<String>('createdAt');
    deploymentId = registerOutput<String>('deploymentId');
    deploymentRetention = registerOutput<int?>('deploymentRetention');
    enabled = registerOutput<bool>('enabled');
    fallbackFile = registerOutput<String?>('fallbackFile');
    framework = registerOutput<String>('framework');
    installCommand = registerOutput<String?>('installCommand');
    installationId = registerOutput<String?>('installationId');
    logging = registerOutput<bool>('logging');
    this.name = registerOutput<String>('name');
    outputDirectory = registerOutput<String?>('outputDirectory');
    projectId = registerOutput<String>('projectId');
    providerBranch = registerOutput<String?>('providerBranch');
    providerRepositoryId = registerOutput<String?>('providerRepositoryId');
    providerRootDirectory = registerOutput<String?>('providerRootDirectory');
    providerSilentMode = registerOutput<bool?>('providerSilentMode');
    runtimeSpecification = registerOutput<String>('runtimeSpecification');
    siteId = registerOutput<String>('siteId');
    startCommand = registerOutput<String?>('startCommand');
    timeout = registerOutput<int>('timeout');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [Site] resource's state with the given [name] and [id].
  static Site get(
    String name,
    pulumi.Input<String> id, {
    SiteState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Site._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Site._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/site:Site',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    adapter = registerOutput<String>('adapter');
    analytics = registerOutput<bool>('analytics');
    buildCommand = registerOutput<String?>('buildCommand');
    buildRuntime = registerOutput<String>('buildRuntime');
    buildSpecification = registerOutput<String>('buildSpecification');
    createdAt = registerOutput<String>('createdAt');
    deploymentId = registerOutput<String>('deploymentId');
    deploymentRetention = registerOutput<int?>('deploymentRetention');
    enabled = registerOutput<bool>('enabled');
    fallbackFile = registerOutput<String?>('fallbackFile');
    framework = registerOutput<String>('framework');
    installCommand = registerOutput<String?>('installCommand');
    installationId = registerOutput<String?>('installationId');
    logging = registerOutput<bool>('logging');
    this.name = registerOutput<String>('name');
    outputDirectory = registerOutput<String?>('outputDirectory');
    projectId = registerOutput<String>('projectId');
    providerBranch = registerOutput<String?>('providerBranch');
    providerRepositoryId = registerOutput<String?>('providerRepositoryId');
    providerRootDirectory = registerOutput<String?>('providerRootDirectory');
    providerSilentMode = registerOutput<bool?>('providerSilentMode');
    runtimeSpecification = registerOutput<String>('runtimeSpecification');
    siteId = registerOutput<String>('siteId');
    startCommand = registerOutput<String?>('startCommand');
    timeout = registerOutput<int>('timeout');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [Site] resource.
  Site.reference(String urn)
    : super(
        'appwrite:index/site:Site',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    adapter = registerOutput<String>('adapter');
    analytics = registerOutput<bool>('analytics');
    buildCommand = registerOutput<String?>('buildCommand');
    buildRuntime = registerOutput<String>('buildRuntime');
    buildSpecification = registerOutput<String>('buildSpecification');
    createdAt = registerOutput<String>('createdAt');
    deploymentId = registerOutput<String>('deploymentId');
    deploymentRetention = registerOutput<int?>('deploymentRetention');
    enabled = registerOutput<bool>('enabled');
    fallbackFile = registerOutput<String?>('fallbackFile');
    framework = registerOutput<String>('framework');
    installCommand = registerOutput<String?>('installCommand');
    installationId = registerOutput<String?>('installationId');
    logging = registerOutput<bool>('logging');
    name = registerOutput<String>('name');
    outputDirectory = registerOutput<String?>('outputDirectory');
    projectId = registerOutput<String>('projectId');
    providerBranch = registerOutput<String?>('providerBranch');
    providerRepositoryId = registerOutput<String?>('providerRepositoryId');
    providerRootDirectory = registerOutput<String?>('providerRootDirectory');
    providerSilentMode = registerOutput<bool?>('providerSilentMode');
    runtimeSpecification = registerOutput<String>('runtimeSpecification');
    siteId = registerOutput<String>('siteId');
    startCommand = registerOutput<String?>('startCommand');
    timeout = registerOutput<int>('timeout');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
