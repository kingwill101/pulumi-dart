import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_platform_args.dart';
import 'project_platform_state.dart';

class ProjectPlatform extends pulumi.CustomResource {
  /// The Android application ID, such as com.example.app. Required for android platforms and not accepted for other types. At most 255 characters.
  late final pulumi.Output<String?> applicationId;

  /// The Apple bundle identifier, such as com.example.app. Required for apple platforms and not accepted for other types. At most 255 characters.
  late final pulumi.Output<String?> bundleIdentifier;

  /// The platform creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The host name the web app is served from, such as app.example.com, without a scheme, port or path. A leading wildcard such as *.example.com allows every subdomain, though not example.com itself. Required for web platforms and not accepted for other types. At most 253 characters.
  late final pulumi.Output<String?> hostname;

  /// The platform name. At most 128 characters.
  late final pulumi.Output<String> name;

  /// The Windows package identifier name. Required for windows platforms and not accepted for other types. At most 255 characters.
  late final pulumi.Output<String?> packageIdentifierName;

  /// The Linux package name. Required for linux platforms and not accepted for other types. At most 255 characters.
  late final pulumi.Output<String?> packageName;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The platform ID. Generated when not set. Platform IDs are unique across the whole Appwrite instance, not only the project, so a custom ID another project uses is rejected. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectPlatformId;

  /// The platform type: web, android, apple, linux, windows. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The platform last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [ProjectPlatform].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectPlatform]. {@macro pulumi_index_project_platform_project_platform_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectPlatform(
    String name, {
    ProjectPlatformArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectPlatform:ProjectPlatform',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    applicationId = registerOutput<String?>('applicationId');
    bundleIdentifier = registerOutput<String?>('bundleIdentifier');
    createdAt = registerOutput<String>('createdAt');
    hostname = registerOutput<String?>('hostname');
    this.name = registerOutput<String>('name');
    packageIdentifierName = registerOutput<String?>('packageIdentifierName');
    packageName = registerOutput<String?>('packageName');
    projectId = registerOutput<String>('projectId');
    projectPlatformId = registerOutput<String>('projectPlatformId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [ProjectPlatform] resource's state with the given [name] and [id].
  static ProjectPlatform get(
    String name,
    pulumi.Input<String> id, {
    ProjectPlatformState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectPlatform._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectPlatform._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectPlatform:ProjectPlatform',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    applicationId = registerOutput<String?>('applicationId');
    bundleIdentifier = registerOutput<String?>('bundleIdentifier');
    createdAt = registerOutput<String>('createdAt');
    hostname = registerOutput<String?>('hostname');
    this.name = registerOutput<String>('name');
    packageIdentifierName = registerOutput<String?>('packageIdentifierName');
    packageName = registerOutput<String?>('packageName');
    projectId = registerOutput<String>('projectId');
    projectPlatformId = registerOutput<String>('projectPlatformId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [ProjectPlatform] resource.
  ProjectPlatform.reference(String urn)
    : super(
        'appwrite:index/projectPlatform:ProjectPlatform',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    applicationId = registerOutput<String?>('applicationId');
    bundleIdentifier = registerOutput<String?>('bundleIdentifier');
    createdAt = registerOutput<String>('createdAt');
    hostname = registerOutput<String?>('hostname');
    name = registerOutput<String>('name');
    packageIdentifierName = registerOutput<String?>('packageIdentifierName');
    packageName = registerOutput<String?>('packageName');
    projectId = registerOutput<String>('projectId');
    projectPlatformId = registerOutput<String>('projectPlatformId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
