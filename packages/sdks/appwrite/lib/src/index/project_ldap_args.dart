import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_ldap_project_ldap_args_doc}
/// The set of arguments for ProjectLdap.
/// {@endtemplate}
/// {@macro pulumi_index_project_ldap_project_ldap_args_doc}
class const ProjectLdapArgs({
  /// The subtree the user search starts from, such as `ou=people,dc=example,dc=com`.
  required final pulumi.Input<String> baseDn,

  /// The service account that searches for users, such as `cn=appwrite,ou=services,dc=example,dc=com`. Without it, the search is anonymous.
  final pulumi.Input<String?>? bindDn,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The service account's password, as a write-only argument. Read from the configuration during apply and never persisted; Appwrite never returns it either, so a change made outside Terraform is not detected. It is sent on every apply, because Appwrite asks for it again whenever the hosts, port, encryption, verification, certificate or bindDn change. Leaving it out clears it. Change bindPasswordWoVersion to apply a new value. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? bindPasswordWo,

  /// Increment to apply a changed bind_password_wo.
  final pulumi.Input<int?>? bindPasswordWoVersion,

  /// The certificate, in PEM format, of the authority that signed the directory's certificate, or the directory's own certificate when it is self-signed. Several can follow one another. Without it, the system's trusted authorities are used.
  final pulumi.Input<String?>? certificate,

  /// The attribute holding the user's email address. Defaults to `mail`.
  final pulumi.Input<String?>? emailAttribute,

  /// Whether users can sign in with the directory. While it is true, Appwrite connects to the directory and binds as the service account whenever the configuration is saved, and rejects a configuration that fails. Enabling it needs the project's LDAP add-on. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// How the connection is encrypted: `ldaps` for TLS from the first byte, `starttls` to upgrade a plain connection, or `none`, for a trusted network only. Defaults to `ldaps`.
  final pulumi.Input<String?>? encryption,

  /// The directory's host names or IP addresses, without a scheme or port, tried in order until one answers. Up to 10. Write an IPv6 address without brackets. Appwrite refuses a host that resolves to a private address.
  required final pulumi.Input<List<String>> hosts,

  /// The attribute holding an identifier that stays the same when an entry is renamed or moved. Use `objectGUID` on Active Directory. Defaults to `entryUUID`.
  final pulumi.Input<String?>? idAttribute,

  /// The attribute holding the user's display name. Defaults to `cn`.
  final pulumi.Input<String?>? nameAttribute,

  /// The attribute holding the user's phone number, in international format, such as `mobile`. Without it, the phone number is not mapped.
  final pulumi.Input<String?>? phoneAttribute,

  /// The directory's port. Defaults to 636 with `ldaps` encryption and 389 otherwise.
  final pulumi.Input<int?>? port,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// A group a user must belong to in order to sign in, checked on every sign-in, such as `cn=staff,ou=groups,dc=example,dc=com`. Without it, every user the directory authenticates can sign in.
  final pulumi.Input<String?>? requiredGroupDn,

  /// How many seconds to wait for the directory to connect and to answer each operation, from 1 to 30. Defaults to `10`.
  final pulumi.Input<int?>? timeout,

  /// The LDAP filter that finds the user signing in. `{username}` stands for what they type, and must appear at least once. For example `(sAMAccountName={username})` on Active Directory, or `(|(uid={username})(mail={username}))` to accept a username or an email address. Defaults to `(uid={username})`.
  final pulumi.Input<String?>? userFilter,

  /// Whether the directory's certificate is verified. Has no effect with `none` encryption. Defaults to `true`.
  final pulumi.Input<bool?>? verification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseDn': baseDn,
      'bindDn': ?bindDn,
      'bindPasswordWo': ?bindPasswordWo,
      'bindPasswordWoVersion': ?bindPasswordWoVersion,
      'certificate': ?certificate,
      'emailAttribute': ?emailAttribute,
      'enabled': ?enabled,
      'encryption': ?encryption,
      'hosts': hosts,
      'idAttribute': ?idAttribute,
      'nameAttribute': ?nameAttribute,
      'phoneAttribute': ?phoneAttribute,
      'port': ?port,
      'projectId': ?projectId,
      'requiredGroupDn': ?requiredGroupDn,
      'timeout': ?timeout,
      'userFilter': ?userFilter,
      'verification': ?verification,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseDn: pulumi.decodeInput(map['baseDn'], pulumi.decodeString),
      bindDn: pulumi.decodeOptionalInput(map['bindDn'], pulumi.decodeString),
      bindPasswordWo: pulumi.decodeOptionalInput(
        map['bindPasswordWo'],
        pulumi.decodeString,
      ),
      bindPasswordWoVersion: pulumi.decodeOptionalInput(
        map['bindPasswordWoVersion'],
        pulumi.decodeInt,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
        pulumi.decodeString,
      ),
      emailAttribute: pulumi.decodeOptionalInput(
        map['emailAttribute'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encryption: pulumi.decodeOptionalInput(
        map['encryption'],
        pulumi.decodeString,
      ),
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      idAttribute: pulumi.decodeOptionalInput(
        map['idAttribute'],
        pulumi.decodeString,
      ),
      nameAttribute: pulumi.decodeOptionalInput(
        map['nameAttribute'],
        pulumi.decodeString,
      ),
      phoneAttribute: pulumi.decodeOptionalInput(
        map['phoneAttribute'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      requiredGroupDn: pulumi.decodeOptionalInput(
        map['requiredGroupDn'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      userFilter: pulumi.decodeOptionalInput(
        map['userFilter'],
        pulumi.decodeString,
      ),
      verification: pulumi.decodeOptionalInput(
        map['verification'],
        pulumi.decodeBool,
      ),
    );
  }
}
