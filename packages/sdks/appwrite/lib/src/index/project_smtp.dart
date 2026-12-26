import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_smtp_args.dart';
import 'project_smtp_state.dart';

class ProjectSmtp extends pulumi.CustomResource {
  /// Whether Appwrite sends the project's emails through this server. While it is true, Appwrite connects to the server and authenticates whenever the configuration is saved, and rejects a configuration that fails. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The SMTP server's host name or IP address, without a scheme or port.
  late final pulumi.Output<String> host;

  /// The password to authenticate with. Stored in Terraform state; prefer password_wo, which is not. Appwrite never returns the password, so a change made outside Terraform is not detected. Leaving out both password and passwordWo clears it.
  late final pulumi.Output<String?> password;

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The password to authenticate with, as a write-only argument. Read from the configuration during apply and never persisted. Change passwordWoVersion to apply a new value, since Terraform cannot detect a change in a value it does not store. Requires Terraform 1.11 or later.
  late final pulumi.Output<String?> passwordWo;

  /// Increment to apply a changed password_wo.
  late final pulumi.Output<int?> passwordWoVersion;

  /// The SMTP server's port.
  late final pulumi.Output<int> port;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The email address replies go to.
  late final pulumi.Output<String?> replyToEmail;

  /// The name replies go to.
  late final pulumi.Output<String?> replyToName;

  /// The encryption to use: tls for STARTTLS, or ssl for implicit TLS. Without it, the connection is not encrypted. Appwrite cannot remove this setting once it is stored, so it can be changed between tls and ssl but not removed again.
  late final pulumi.Output<String?> secure;

  /// The email address emails are sent from.
  late final pulumi.Output<String> senderEmail;

  /// The name emails are sent from.
  late final pulumi.Output<String?> senderName;

  /// The username to authenticate with. Without one, Appwrite does not authenticate.
  late final pulumi.Output<String?> username;

  /// Creates a new [ProjectSmtp].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectSmtp]. {@macro pulumi_index_project_smtp_project_smtp_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectSmtp(
    String name, {
    ProjectSmtpArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectSmtp:ProjectSmtp',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['password', 'passwordWo'],
       ) {
    enabled = registerOutput<bool>('enabled');
    host = registerOutput<String>('host');
    password = registerOutput<String?>('password', isSecret: true);
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    secure = registerOutput<String?>('secure');
    senderEmail = registerOutput<String>('senderEmail');
    senderName = registerOutput<String?>('senderName');
    username = registerOutput<String?>('username');
  }

  /// Gets an existing [ProjectSmtp] resource's state with the given [name] and [id].
  static ProjectSmtp get(
    String name,
    pulumi.Input<String> id, {
    ProjectSmtpState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectSmtp._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectSmtp._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectSmtp:ProjectSmtp',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    enabled = registerOutput<bool>('enabled');
    host = registerOutput<String>('host');
    password = registerOutput<String?>('password', isSecret: true);
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    secure = registerOutput<String?>('secure');
    senderEmail = registerOutput<String>('senderEmail');
    senderName = registerOutput<String?>('senderName');
    username = registerOutput<String?>('username');
  }

  /// Creates a typed reference to an existing [ProjectSmtp] resource.
  ProjectSmtp.reference(String urn)
    : super(
        'appwrite:index/projectSmtp:ProjectSmtp',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['password', 'passwordWo'],
        isResourceReference: true,
      ) {
    enabled = registerOutput<bool>('enabled');
    host = registerOutput<String>('host');
    password = registerOutput<String?>('password', isSecret: true);
    passwordWo = registerOutput<String?>('passwordWo', isSecret: true);
    passwordWoVersion = registerOutput<int?>('passwordWoVersion');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    secure = registerOutput<String?>('secure');
    senderEmail = registerOutput<String>('senderEmail');
    senderName = registerOutput<String?>('senderName');
    username = registerOutput<String?>('username');
  }
}
