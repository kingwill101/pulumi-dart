import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_ldap_args.dart';
import 'project_ldap_state.dart';

class ProjectLdap extends pulumi.CustomResource {
  /// The subtree the user search starts from, such as `ou=people,dc=example,dc=com`.
  late final pulumi.Output<String> baseDn;

  /// The service account that searches for users, such as `cn=appwrite,ou=services,dc=example,dc=com`. Without it, the search is anonymous.
  late final pulumi.Output<String?> bindDn;

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The service account's password, as a write-only argument. Read from the configuration during apply and never persisted; Appwrite never returns it either, so a change made outside Terraform is not detected. It is sent on every apply, because Appwrite asks for it again whenever the hosts, port, encryption, verification, certificate or bindDn change. Leaving it out clears it. Change bindPasswordWoVersion to apply a new value. Requires Terraform 1.11 or later.
  late final pulumi.Output<String?> bindPasswordWo;

  /// Increment to apply a changed bind_password_wo.
  late final pulumi.Output<int?> bindPasswordWoVersion;

  /// The certificate, in PEM format, of the authority that signed the directory's certificate, or the directory's own certificate when it is self-signed. Several can follow one another. Without it, the system's trusted authorities are used.
  late final pulumi.Output<String?> certificate;

  /// The attribute holding the user's email address. Defaults to `mail`.
  late final pulumi.Output<String> emailAttribute;

  /// Whether users can sign in with the directory. While it is true, Appwrite connects to the directory and binds as the service account whenever the configuration is saved, and rejects a configuration that fails. Enabling it needs the project's LDAP add-on. Defaults to `true`.
  late final pulumi.Output<bool> enabled;

  /// How the connection is encrypted: `ldaps` for TLS from the first byte, `starttls` to upgrade a plain connection, or `none`, for a trusted network only. Defaults to `ldaps`.
  late final pulumi.Output<String> encryption;

  /// The directory's host names or IP addresses, without a scheme or port, tried in order until one answers. Up to 10. Write an IPv6 address without brackets. Appwrite refuses a host that resolves to a private address.
  late final pulumi.Output<List<String>> hosts;

  /// The attribute holding an identifier that stays the same when an entry is renamed or moved. Use `objectGUID` on Active Directory. Defaults to `entryUUID`.
  late final pulumi.Output<String> idAttribute;

  /// The attribute holding the user's display name. Defaults to `cn`.
  late final pulumi.Output<String> nameAttribute;

  /// The attribute holding the user's phone number, in international format, such as `mobile`. Without it, the phone number is not mapped.
  late final pulumi.Output<String?> phoneAttribute;

  /// The directory's port. Defaults to 636 with `ldaps` encryption and 389 otherwise.
  late final pulumi.Output<int> port;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// A group a user must belong to in order to sign in, checked on every sign-in, such as `cn=staff,ou=groups,dc=example,dc=com`. Without it, every user the directory authenticates can sign in.
  late final pulumi.Output<String?> requiredGroupDn;

  /// How many seconds to wait for the directory to connect and to answer each operation, from 1 to 30. Defaults to `10`.
  late final pulumi.Output<int> timeout;

  /// The LDAP filter that finds the user signing in. `{username}` stands for what they type, and must appear at least once. For example `(sAMAccountName={username})` on Active Directory, or `(|(uid={username})(mail={username}))` to accept a username or an email address. Defaults to `(uid={username})`.
  late final pulumi.Output<String> userFilter;

  /// Whether the directory's certificate is verified. Has no effect with `none` encryption. Defaults to `true`.
  late final pulumi.Output<bool> verification;

  /// Creates a new [ProjectLdap].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectLdap]. {@macro pulumi_index_project_ldap_project_ldap_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectLdap(
    String name, {
    ProjectLdapArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectLdap:ProjectLdap',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['bindPasswordWo'],
       ) {
    baseDn = registerOutput<String>('baseDn');
    bindDn = registerOutput<String?>('bindDn');
    bindPasswordWo = registerOutput<String?>('bindPasswordWo', isSecret: true);
    bindPasswordWoVersion = registerOutput<int?>('bindPasswordWoVersion');
    certificate = registerOutput<String?>('certificate');
    emailAttribute = registerOutput<String>('emailAttribute');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<String>('encryption');
    hosts = registerOutput<List<String>>(
      'hosts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    idAttribute = registerOutput<String>('idAttribute');
    nameAttribute = registerOutput<String>('nameAttribute');
    phoneAttribute = registerOutput<String?>('phoneAttribute');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    requiredGroupDn = registerOutput<String?>('requiredGroupDn');
    timeout = registerOutput<int>('timeout');
    userFilter = registerOutput<String>('userFilter');
    verification = registerOutput<bool>('verification');
  }

  /// Gets an existing [ProjectLdap] resource's state with the given [name] and [id].
  static ProjectLdap get(
    String name,
    pulumi.Input<String> id, {
    ProjectLdapState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectLdap._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectLdap._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectLdap:ProjectLdap',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    baseDn = registerOutput<String>('baseDn');
    bindDn = registerOutput<String?>('bindDn');
    bindPasswordWo = registerOutput<String?>('bindPasswordWo', isSecret: true);
    bindPasswordWoVersion = registerOutput<int?>('bindPasswordWoVersion');
    certificate = registerOutput<String?>('certificate');
    emailAttribute = registerOutput<String>('emailAttribute');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<String>('encryption');
    hosts = registerOutput<List<String>>(
      'hosts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    idAttribute = registerOutput<String>('idAttribute');
    nameAttribute = registerOutput<String>('nameAttribute');
    phoneAttribute = registerOutput<String?>('phoneAttribute');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    requiredGroupDn = registerOutput<String?>('requiredGroupDn');
    timeout = registerOutput<int>('timeout');
    userFilter = registerOutput<String>('userFilter');
    verification = registerOutput<bool>('verification');
  }

  /// Creates a typed reference to an existing [ProjectLdap] resource.
  ProjectLdap.reference(String urn)
    : super(
        'appwrite:index/projectLdap:ProjectLdap',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['bindPasswordWo'],
        isResourceReference: true,
      ) {
    baseDn = registerOutput<String>('baseDn');
    bindDn = registerOutput<String?>('bindDn');
    bindPasswordWo = registerOutput<String?>('bindPasswordWo', isSecret: true);
    bindPasswordWoVersion = registerOutput<int?>('bindPasswordWoVersion');
    certificate = registerOutput<String?>('certificate');
    emailAttribute = registerOutput<String>('emailAttribute');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<String>('encryption');
    hosts = registerOutput<List<String>>(
      'hosts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    idAttribute = registerOutput<String>('idAttribute');
    nameAttribute = registerOutput<String>('nameAttribute');
    phoneAttribute = registerOutput<String?>('phoneAttribute');
    port = registerOutput<int>('port');
    projectId = registerOutput<String>('projectId');
    requiredGroupDn = registerOutput<String?>('requiredGroupDn');
    timeout = registerOutput<int>('timeout');
    userFilter = registerOutput<String>('userFilter');
    verification = registerOutput<bool>('verification');
  }
}
