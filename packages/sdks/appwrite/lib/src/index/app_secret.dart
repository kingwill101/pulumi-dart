import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_secret_args.dart';
import 'app_secret_state.dart';

class AppSecret extends pulumi.CustomResource {
  /// The ID of the app the secret belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> appId;

  /// The secret creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The last six characters of the secret, to tell secrets apart without revealing them.
  late final pulumi.Output<String> hint;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The client secret. Appwrite shows it only when it is created, so it is empty for a secret that was imported.
  late final pulumi.Output<String> secret;

  /// Creates a new [AppSecret].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AppSecret]. {@macro pulumi_index_app_secret_app_secret_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AppSecret(
    String name, {
    AppSecretArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/appSecret:AppSecret',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['secret'],
       ) {
    appId = registerOutput<String>('appId');
    createdAt = registerOutput<String>('createdAt');
    hint = registerOutput<String>('hint');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
  }

  /// Gets an existing [AppSecret] resource's state with the given [name] and [id].
  static AppSecret get(
    String name,
    pulumi.Input<String> id, {
    AppSecretState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AppSecret._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AppSecret._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/appSecret:AppSecret',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    appId = registerOutput<String>('appId');
    createdAt = registerOutput<String>('createdAt');
    hint = registerOutput<String>('hint');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
  }

  /// Creates a typed reference to an existing [AppSecret] resource.
  AppSecret.reference(String urn)
    : super(
        'appwrite:index/appSecret:AppSecret',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['secret'],
        isResourceReference: true,
      ) {
    appId = registerOutput<String>('appId');
    createdAt = registerOutput<String>('createdAt');
    hint = registerOutput<String>('hint');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
  }
}
