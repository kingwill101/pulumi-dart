// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Email server settings.
/// https://grafana.com/docs/grafana/v9.0/setup-grafana/configure-grafana/#smtp
class SmtpResponse {
  /// Enable this to allow Grafana to send email. Default is false
  final pulumi.Input<bool?>? enabled;

  /// Address used when sending out emails
  /// https://pkg.go.dev/net/mail#Address
  final pulumi.Input<String?>? fromAddress;

  /// Name to be used when sending out emails. Default is "Azure Managed Grafana Notification"
  /// https://pkg.go.dev/net/mail#Address
  final pulumi.Input<String?>? fromName;

  /// SMTP server hostname with port, e.g. test.email.net:587
  final pulumi.Input<String?>? host;

  /// Password of SMTP auth. If the password contains # or ;, then you have to wrap it with triple quotes
  final pulumi.Input<String?>? password;

  /// Verify SSL for SMTP server. Default is false
  /// https://pkg.go.dev/crypto/tls#Config
  final pulumi.Input<bool?>? skipVerify;

  /// The StartTLSPolicy setting of the SMTP configuration
  /// https://pkg.go.dev/github.com/go-mail/mail#StartTLSPolicy
  final pulumi.Input<String?>? startTLSPolicy;

  /// User of SMTP auth
  final pulumi.Input<String?>? user;

  /// Creates a new [SmtpResponse].
  /// [enabled] Enable this to allow Grafana to send email. Default is false
  /// [fromAddress] Address used when sending out emails
  /// [fromName] Name to be used when sending out emails. Default is "Azure Managed Grafana Notification"
  /// [host] SMTP server hostname with port, e.g. test.email.net:587
  /// [password] Password of SMTP auth. If the password contains # or ;, then you have to wrap it with triple quotes
  /// [skipVerify] Verify SSL for SMTP server. Default is false
  /// [startTLSPolicy] The StartTLSPolicy setting of the SMTP configuration
  /// [user] User of SMTP auth
  new({
    pulumi.Input<bool?>? enabled,
    this.fromAddress,
    this.fromName,
    this.host,
    this.password,
    this.skipVerify,
    this.startTLSPolicy,
    this.user,
  }) : enabled = enabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'fromAddress': ?fromAddress,
      'fromName': ?fromName,
      'host': ?host,
      'password': ?password,
      'skipVerify': ?skipVerify,
      'startTLSPolicy': ?startTLSPolicy,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      fromAddress: pulumi.decodeOptionalInput(
        map['fromAddress'],
        pulumi.decodeString,
      ),
      fromName: pulumi.decodeOptionalInput(
        map['fromName'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      skipVerify: pulumi.decodeOptionalInput(
        map['skipVerify'],
        pulumi.decodeBool,
      ),
      startTLSPolicy: pulumi.decodeOptionalInput(
        map['startTLSPolicy'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
