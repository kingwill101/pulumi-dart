import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_smtp_project_smtp_args_doc}
/// The set of arguments for ProjectSmtp.
/// {@endtemplate}
/// {@macro pulumi_index_project_smtp_project_smtp_args_doc}
class const ProjectSmtpArgs({
  /// Whether Appwrite sends the project's emails through this server. While it is true, Appwrite connects to the server and authenticates whenever the configuration is saved, and rejects a configuration that fails. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The SMTP server's host name or IP address, without a scheme or port.
  required final pulumi.Input<String> host,

  /// The password to authenticate with. Stored in Terraform state; prefer password_wo, which is not. Appwrite never returns the password, so a change made outside Terraform is not detected. Leaving out both password and passwordWo clears it.
  final pulumi.Input<String?>? password,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The password to authenticate with, as a write-only argument. Read from the configuration during apply and never persisted. Change passwordWoVersion to apply a new value, since Terraform cannot detect a change in a value it does not store. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? passwordWo,

  /// Increment to apply a changed password_wo.
  final pulumi.Input<int?>? passwordWoVersion,

  /// The SMTP server's port.
  required final pulumi.Input<int> port,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The email address replies go to.
  final pulumi.Input<String?>? replyToEmail,

  /// The name replies go to.
  final pulumi.Input<String?>? replyToName,

  /// The encryption to use: tls for STARTTLS, or ssl for implicit TLS. Without it, the connection is not encrypted. Appwrite cannot remove this setting once it is stored, so it can be changed between tls and ssl but not removed again.
  final pulumi.Input<String?>? secure,

  /// The email address emails are sent from.
  required final pulumi.Input<String> senderEmail,

  /// The name emails are sent from.
  final pulumi.Input<String?>? senderName,

  /// The username to authenticate with. Without one, Appwrite does not authenticate.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'host': host,
      'password': ?password,
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'port': port,
      'projectId': ?projectId,
      'replyToEmail': ?replyToEmail,
      'replyToName': ?replyToName,
      'secure': ?secure,
      'senderEmail': senderEmail,
      'senderName': ?senderName,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      replyToEmail: pulumi.decodeOptionalInput(
        map['replyToEmail'],
        pulumi.decodeString,
      ),
      replyToName: pulumi.decodeOptionalInput(
        map['replyToName'],
        pulumi.decodeString,
      ),
      secure: pulumi.decodeOptionalInput(map['secure'], pulumi.decodeString),
      senderEmail: pulumi.decodeInput(map['senderEmail'], pulumi.decodeString),
      senderName: pulumi.decodeOptionalInput(
        map['senderName'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
