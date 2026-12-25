import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_key_args.dart';
import 'app_key_state.dart';

class AppKey extends pulumi.CustomResource {
  /// The ID of the app the key belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> appId;

  /// The key creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The last six characters of the secret, to tell keys apart without revealing them.
  late final pulumi.Output<String> hint;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The key's secret. Appwrite returns it to a project key with the apps.write scope, so it is filled in on import too; with apps.read alone, the value already in state is kept.
  late final pulumi.Output<String> secret;

  /// Creates a new [AppKey].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AppKey]. {@macro pulumi_index_app_key_app_key_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AppKey(String name, {AppKeyArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'appwrite:index/appKey:AppKey',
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

  /// Gets an existing [AppKey] resource's state with the given [name] and [id].
  static AppKey get(
    String name,
    pulumi.Input<String> id, {
    AppKeyState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AppKey._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AppKey._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/appKey:AppKey',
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

  /// Creates a typed reference to an existing [AppKey] resource.
  AppKey.reference(String urn)
    : super(
        'appwrite:index/appKey:AppKey',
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
