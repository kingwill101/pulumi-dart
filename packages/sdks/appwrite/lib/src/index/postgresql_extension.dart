import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_extension_args.dart';
import 'postgresql_extension_state.dart';

class PostgresqlExtension extends pulumi.CustomResource {
  /// The dedicated database ID to install the extension into. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// The extension name, for example `postgis` or `pgTrgm`. Changing this forces a new resource to be created.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Creates a new [PostgresqlExtension].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PostgresqlExtension]. {@macro pulumi_index_postgresql_extension_postgresql_extension_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PostgresqlExtension(
    String name, {
    PostgresqlExtensionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlExtension:PostgresqlExtension',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    databaseId = registerOutput<String>('databaseId');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
  }

  /// Gets an existing [PostgresqlExtension] resource's state with the given [name] and [id].
  static PostgresqlExtension get(
    String name,
    pulumi.Input<String> id, {
    PostgresqlExtensionState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PostgresqlExtension._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PostgresqlExtension._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlExtension:PostgresqlExtension',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    databaseId = registerOutput<String>('databaseId');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
  }

  /// Creates a typed reference to an existing [PostgresqlExtension] resource.
  PostgresqlExtension.reference(String urn)
    : super(
        'appwrite:index/postgresqlExtension:PostgresqlExtension',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    databaseId = registerOutput<String>('databaseId');
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
  }
}
