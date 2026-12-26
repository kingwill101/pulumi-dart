import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_key_args.dart';
import 'project_key_state.dart';

class ProjectKey extends pulumi.CustomResource {
  /// The most recent access timestamp in ISO 8601 format.
  late final pulumi.Output<String> accessedAt;

  /// The API key creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The expiration timestamp in ISO 8601 format. Omit for no expiration.
  late final pulumi.Output<String?> expire;

  /// The API key name.
  late final pulumi.Output<String> name;

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> organizationId;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The API key ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectKeyId;

  /// The permission scopes granted to the API key. A maximum of 100 scopes is allowed.
  late final pulumi.Output<List<String>> scopes;

  /// The SDKs that have used this API key.
  late final pulumi.Output<List<String>> sdks;

  /// The API key secret.
  late final pulumi.Output<String> secret;

  /// The API key last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [ProjectKey].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectKey]. {@macro pulumi_index_project_key_project_key_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectKey(
    String name, {
    ProjectKeyArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectKey:ProjectKey',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['secret'],
       ) {
    accessedAt = registerOutput<String>('accessedAt');
    createdAt = registerOutput<String>('createdAt');
    expire = registerOutput<String?>('expire');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    projectId = registerOutput<String>('projectId');
    projectKeyId = registerOutput<String>('projectKeyId');
    scopes = registerOutput<List<String>>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sdks = registerOutput<List<String>>(
      'sdks',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    secret = registerOutput<String>('secret', isSecret: true);
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [ProjectKey] resource's state with the given [name] and [id].
  static ProjectKey get(
    String name,
    pulumi.Input<String> id, {
    ProjectKeyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectKey._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectKey._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectKey:ProjectKey',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    accessedAt = registerOutput<String>('accessedAt');
    createdAt = registerOutput<String>('createdAt');
    expire = registerOutput<String?>('expire');
    this.name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    projectId = registerOutput<String>('projectId');
    projectKeyId = registerOutput<String>('projectKeyId');
    scopes = registerOutput<List<String>>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sdks = registerOutput<List<String>>(
      'sdks',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    secret = registerOutput<String>('secret', isSecret: true);
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [ProjectKey] resource.
  ProjectKey.reference(String urn)
    : super(
        'appwrite:index/projectKey:ProjectKey',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['secret'],
        isResourceReference: true,
      ) {
    accessedAt = registerOutput<String>('accessedAt');
    createdAt = registerOutput<String>('createdAt');
    expire = registerOutput<String?>('expire');
    name = registerOutput<String>('name');
    organizationId = registerOutput<String>('organizationId');
    projectId = registerOutput<String>('projectId');
    projectKeyId = registerOutput<String>('projectKeyId');
    scopes = registerOutput<List<String>>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    sdks = registerOutput<List<String>>(
      'sdks',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    secret = registerOutput<String>('secret', isSecret: true);
    updatedAt = registerOutput<String>('updatedAt');
  }
}
