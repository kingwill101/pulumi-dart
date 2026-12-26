import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_user_target_args.dart';
import 'auth_user_target_state.dart';

class AuthUserTarget extends pulumi.CustomResource {
  /// The target ID. Generated when not set. Changing this forces a new resource to be created.
  late final pulumi.Output<String> authUserTargetId;

  /// The target creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// Whether a push provider has reported the device token as expired. Changing the identifier clears it.
  late final pulumi.Output<bool> expired;

  /// Where messages are sent: an email address for `email`, a phone number in E.164 format for `sms`, or a device token for `push`. Must be unique across the project, including the email addresses and phone numbers of its users.
  late final pulumi.Output<String> identifier;

  /// A label for the target, such as the device a push token belongs to. Removing it forces a new resource to be created, because Appwrite cannot clear it.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The ID of the messaging provider to send through, which must be of the same type as the target. When not set, Appwrite uses the project's first provider of that type. Removing it forces a new resource to be created, because Appwrite cannot clear it.
  late final pulumi.Output<String?> providerId;

  /// The kind of target: `email`, `sms` or `push`. Changing this forces a new resource to be created.
  late final pulumi.Output<String> providerType;

  /// The target last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The ID of the user the target belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> userId;

  /// Creates a new [AuthUserTarget].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AuthUserTarget]. {@macro pulumi_index_auth_user_target_auth_user_target_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AuthUserTarget(
    String name, {
    AuthUserTargetArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/authUserTarget:AuthUserTarget',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    authUserTargetId = registerOutput<String>('authUserTargetId');
    createdAt = registerOutput<String>('createdAt');
    expired = registerOutput<bool>('expired');
    identifier = registerOutput<String>('identifier');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    providerId = registerOutput<String?>('providerId');
    providerType = registerOutput<String>('providerType');
    updatedAt = registerOutput<String>('updatedAt');
    userId = registerOutput<String>('userId');
  }

  /// Gets an existing [AuthUserTarget] resource's state with the given [name] and [id].
  static AuthUserTarget get(
    String name,
    pulumi.Input<String> id, {
    AuthUserTargetState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return AuthUserTarget._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  AuthUserTarget._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/authUserTarget:AuthUserTarget',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    authUserTargetId = registerOutput<String>('authUserTargetId');
    createdAt = registerOutput<String>('createdAt');
    expired = registerOutput<bool>('expired');
    identifier = registerOutput<String>('identifier');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    providerId = registerOutput<String?>('providerId');
    providerType = registerOutput<String>('providerType');
    updatedAt = registerOutput<String>('updatedAt');
    userId = registerOutput<String>('userId');
  }

  /// Creates a typed reference to an existing [AuthUserTarget] resource.
  AuthUserTarget.reference(String urn)
    : super(
        'appwrite:index/authUserTarget:AuthUserTarget',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    authUserTargetId = registerOutput<String>('authUserTargetId');
    createdAt = registerOutput<String>('createdAt');
    expired = registerOutput<bool>('expired');
    identifier = registerOutput<String>('identifier');
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    providerId = registerOutput<String?>('providerId');
    providerType = registerOutput<String>('providerType');
    updatedAt = registerOutput<String>('updatedAt');
    userId = registerOutput<String>('userId');
  }
}
