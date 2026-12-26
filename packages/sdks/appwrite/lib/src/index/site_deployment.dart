import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_deployment_args.dart';
import 'site_deployment_state.dart';
import 'site_deployment_timeouts.dart';

class SiteDeployment extends pulumi.CustomResource {
  /// Whether to activate this deployment after creation. Changing this forces a new resource to be created.
  late final pulumi.Output<bool> activate;

  /// Custom build command for code deployments. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> buildCommand;

  /// The build duration in seconds.
  late final pulumi.Output<int> buildDuration;

  /// The build logs.
  late final pulumi.Output<String> buildLogs;

  /// The build output size in bytes.
  late final pulumi.Output<int> buildSize;

  /// Hash of the code file for drift detection. Use filesha256() to compute. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> codeHash;

  /// Local path to the code file to upload. Required when sourceType is code. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> codePath;

  /// The deployment creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// Custom install command for code deployments. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> installCommand;

  /// Build output directory for code deployments. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> outputDirectory;

  /// Repository owner for template deployments. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> owner;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Reference value for template deployments (e.g. branch name, tag, or commit hash). Changing this forces a new resource to be created.
  late final pulumi.Output<String?> reference;

  /// Repository name for template deployments. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> repository;

  /// Root directory in the repository for template deployments. Changing this forces a new resource to be created.
  late final pulumi.Output<String?> rootDirectory;

  /// The site ID this deployment belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> siteId;

  /// The source code size in bytes.
  late final pulumi.Output<int> sourceSize;

  /// The deployment source type. Must be one of "code" or "template". Changing this forces a new resource to be created.
  late final pulumi.Output<String> sourceType;

  /// The deployment build status.
  late final pulumi.Output<String> status;
  late final pulumi.Output<SiteDeploymentTimeouts?> timeouts;

  /// The total size in bytes.
  late final pulumi.Output<int> totalSize;

  /// Reference type for template deployments (e.g. "branch", "tag", "commit"). Changing this forces a new resource to be created.
  late final pulumi.Output<String?> type;

  /// The deployment last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Whether to wait for the deployment to reach ready status before completing. Defaults to true.
  late final pulumi.Output<bool> waitForReady;

  /// Creates a new [SiteDeployment].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [SiteDeployment]. {@macro pulumi_index_site_deployment_site_deployment_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  SiteDeployment(
    String name, {
    SiteDeploymentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/siteDeployment:SiteDeployment',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    activate = registerOutput<bool>('activate');
    buildCommand = registerOutput<String?>('buildCommand');
    buildDuration = registerOutput<int>('buildDuration');
    buildLogs = registerOutput<String>('buildLogs');
    buildSize = registerOutput<int>('buildSize');
    codeHash = registerOutput<String?>('codeHash');
    codePath = registerOutput<String?>('codePath');
    createdAt = registerOutput<String>('createdAt');
    installCommand = registerOutput<String?>('installCommand');
    outputDirectory = registerOutput<String?>('outputDirectory');
    owner = registerOutput<String?>('owner');
    projectId = registerOutput<String>('projectId');
    reference = registerOutput<String?>('reference');
    repository = registerOutput<String?>('repository');
    rootDirectory = registerOutput<String?>('rootDirectory');
    siteId = registerOutput<String>('siteId');
    sourceSize = registerOutput<int>('sourceSize');
    sourceType = registerOutput<String>('sourceType');
    status = registerOutput<String>('status');
    timeouts = registerOutput<SiteDeploymentTimeouts?>(
      'timeouts',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, SiteDeploymentTimeouts.fromMap),
    );
    totalSize = registerOutput<int>('totalSize');
    type = registerOutput<String?>('type');
    updatedAt = registerOutput<String>('updatedAt');
    waitForReady = registerOutput<bool>('waitForReady');
  }

  /// Gets an existing [SiteDeployment] resource's state with the given [name] and [id].
  static SiteDeployment get(
    String name,
    pulumi.Input<String> id, {
    SiteDeploymentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return SiteDeployment._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  SiteDeployment._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/siteDeployment:SiteDeployment',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    activate = registerOutput<bool>('activate');
    buildCommand = registerOutput<String?>('buildCommand');
    buildDuration = registerOutput<int>('buildDuration');
    buildLogs = registerOutput<String>('buildLogs');
    buildSize = registerOutput<int>('buildSize');
    codeHash = registerOutput<String?>('codeHash');
    codePath = registerOutput<String?>('codePath');
    createdAt = registerOutput<String>('createdAt');
    installCommand = registerOutput<String?>('installCommand');
    outputDirectory = registerOutput<String?>('outputDirectory');
    owner = registerOutput<String?>('owner');
    projectId = registerOutput<String>('projectId');
    reference = registerOutput<String?>('reference');
    repository = registerOutput<String?>('repository');
    rootDirectory = registerOutput<String?>('rootDirectory');
    siteId = registerOutput<String>('siteId');
    sourceSize = registerOutput<int>('sourceSize');
    sourceType = registerOutput<String>('sourceType');
    status = registerOutput<String>('status');
    timeouts = registerOutput<SiteDeploymentTimeouts?>(
      'timeouts',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, SiteDeploymentTimeouts.fromMap),
    );
    totalSize = registerOutput<int>('totalSize');
    type = registerOutput<String?>('type');
    updatedAt = registerOutput<String>('updatedAt');
    waitForReady = registerOutput<bool>('waitForReady');
  }

  /// Creates a typed reference to an existing [SiteDeployment] resource.
  SiteDeployment.reference(String urn)
    : super(
        'appwrite:index/siteDeployment:SiteDeployment',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    activate = registerOutput<bool>('activate');
    buildCommand = registerOutput<String?>('buildCommand');
    buildDuration = registerOutput<int>('buildDuration');
    buildLogs = registerOutput<String>('buildLogs');
    buildSize = registerOutput<int>('buildSize');
    codeHash = registerOutput<String?>('codeHash');
    codePath = registerOutput<String?>('codePath');
    createdAt = registerOutput<String>('createdAt');
    installCommand = registerOutput<String?>('installCommand');
    outputDirectory = registerOutput<String?>('outputDirectory');
    owner = registerOutput<String?>('owner');
    projectId = registerOutput<String>('projectId');
    reference = registerOutput<String?>('reference');
    repository = registerOutput<String?>('repository');
    rootDirectory = registerOutput<String?>('rootDirectory');
    siteId = registerOutput<String>('siteId');
    sourceSize = registerOutput<int>('sourceSize');
    sourceType = registerOutput<String>('sourceType');
    status = registerOutput<String>('status');
    timeouts = registerOutput<SiteDeploymentTimeouts?>(
      'timeouts',
      decoder: (raw) =>
          pulumi.decodeNullableObject(raw, SiteDeploymentTimeouts.fromMap),
    );
    totalSize = registerOutput<int>('totalSize');
    type = registerOutput<String?>('type');
    updatedAt = registerOutput<String>('updatedAt');
    waitForReady = registerOutput<bool>('waitForReady');
  }
}
