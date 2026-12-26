import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_auth_methods_args.dart';
import 'project_auth_methods_state.dart';

class ProjectAuthMethods extends pulumi.CustomResource {
  /// Whether users can create anonymous sessions. Defaults to `true`.
  late final pulumi.Output<bool> anonymous;

  /// Whether users can sign in with a one-time code sent to their email address. Defaults to `true`.
  late final pulumi.Output<bool> emailOtp;

  /// Whether users can sign up and sign in with an email address and password. Defaults to `true`.
  late final pulumi.Output<bool> emailPassword;

  /// Whether users can join the project by accepting a team invitation. Defaults to `true`.
  late final pulumi.Output<bool> invites;

  /// Whether users can create JWTs for their session. Defaults to `true`.
  late final pulumi.Output<bool> jwt;

  /// Whether users can sign in with a magic URL sent to their email address. Defaults to `true`.
  late final pulumi.Output<bool> magicUrl;

  /// Whether users can sign in with a one-time code sent to their phone number by SMS. Defaults to `true`.
  late final pulumi.Output<bool> phone;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Creates a new [ProjectAuthMethods].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectAuthMethods]. {@macro pulumi_index_project_auth_methods_project_auth_methods_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectAuthMethods(
    String name, {
    ProjectAuthMethodsArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectAuthMethods:ProjectAuthMethods',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    anonymous = registerOutput<bool>('anonymous');
    emailOtp = registerOutput<bool>('emailOtp');
    emailPassword = registerOutput<bool>('emailPassword');
    invites = registerOutput<bool>('invites');
    jwt = registerOutput<bool>('jwt');
    magicUrl = registerOutput<bool>('magicUrl');
    phone = registerOutput<bool>('phone');
    projectId = registerOutput<String>('projectId');
  }

  /// Gets an existing [ProjectAuthMethods] resource's state with the given [name] and [id].
  static ProjectAuthMethods get(
    String name,
    pulumi.Input<String> id, {
    ProjectAuthMethodsState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectAuthMethods._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectAuthMethods._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectAuthMethods:ProjectAuthMethods',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    anonymous = registerOutput<bool>('anonymous');
    emailOtp = registerOutput<bool>('emailOtp');
    emailPassword = registerOutput<bool>('emailPassword');
    invites = registerOutput<bool>('invites');
    jwt = registerOutput<bool>('jwt');
    magicUrl = registerOutput<bool>('magicUrl');
    phone = registerOutput<bool>('phone');
    projectId = registerOutput<String>('projectId');
  }

  /// Creates a typed reference to an existing [ProjectAuthMethods] resource.
  ProjectAuthMethods.reference(String urn)
    : super(
        'appwrite:index/projectAuthMethods:ProjectAuthMethods',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    anonymous = registerOutput<bool>('anonymous');
    emailOtp = registerOutput<bool>('emailOtp');
    emailPassword = registerOutput<bool>('emailPassword');
    invites = registerOutput<bool>('invites');
    jwt = registerOutput<bool>('jwt');
    magicUrl = registerOutput<bool>('magicUrl');
    phone = registerOutput<bool>('phone');
    projectId = registerOutput<String>('projectId');
  }
}
