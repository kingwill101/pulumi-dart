import 'package:pulumi/pulumi.dart' as pulumi;
import 'git_lab_instance_args.dart';

/// Registers a self-managed GitLab instance with the organization, together with the GitLab OAuth application that organization members use to connect their GitLab accounts on it. The URL and OAuth application ID cannot be changed after registration, and the OAuth application secret is never returned. Returns 400 if the URL or the OAuth application is not valid, 404 if self-managed GitLab instances are not available to the organization, and 409 if the organization already registered the URL.
class GitLabInstance extends pulumi.CustomResource {
  /// Whether this is the GitLab instance provided by the Pulumi installation, rather than a self-managed instance registered with the organization.
  late final pulumi.Output<bool> builtIn;
  /// The redirect URI to configure on the GitLab OAuth application of a self-managed instance. Empty for the instance provided by the Pulumi installation.
  late final pulumi.Output<String> callbackUrl;
  /// When the instance was registered. Absent for the instance provided by the Pulumi installation.
  late final pulumi.Output<String?> created;
  /// The unique identifier of the GitLab instance.
  late final pulumi.Output<String> instanceId;
  /// The username of the GitLab account the current user connected on this instance. Absent if the user has not connected an account, and for the instance provided by the Pulumi installation.
  late final pulumi.Output<String?> linkedUsername;
  /// The display name of a self-managed instance. Empty for the instance provided by the Pulumi installation.
  late final pulumi.Output<String> name;
  /// The application ID of the GitLab OAuth application used to connect GitLab accounts on this instance.
  late final pulumi.Output<String> oauthClientId;
  /// The web URL of the GitLab instance (e.g. 'https://gitlab.example.com').
  late final pulumi.Output<String> url;

  /// Creates a new [GitLabInstance].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [GitLabInstance]. {@macro pulumi_api_integrations_git_lab_instance_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  GitLabInstance(
    String name, {
    GitLabInstanceArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
          'pulumiservice:api/integrations:GitLabInstance',
          name,
          pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
          options ?? pulumi.CustomResourceOptions(),
        ) {
    builtIn = registerOutput<bool>('builtIn');
    callbackUrl = registerOutput<String>('callbackUrl');
    created = registerOutput<String?>('created');
    instanceId = registerOutput<String>('instanceId');
    linkedUsername = registerOutput<String?>('linkedUsername');
    this.name = registerOutput<String>('name');
    oauthClientId = registerOutput<String>('oauthClientId');
    url = registerOutput<String>('url');
  }

  /// Creates a typed reference to an existing [GitLabInstance] resource.
  GitLabInstance.reference(String urn)
    : super(
        'pulumiservice:api/integrations:GitLabInstance',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    builtIn = registerOutput<bool>('builtIn');
    callbackUrl = registerOutput<String>('callbackUrl');
    created = registerOutput<String?>('created');
    instanceId = registerOutput<String>('instanceId');
    linkedUsername = registerOutput<String?>('linkedUsername');
    this.name = registerOutput<String>('name');
    oauthClientId = registerOutput<String>('oauthClientId');
    url = registerOutput<String>('url');
  }
}
