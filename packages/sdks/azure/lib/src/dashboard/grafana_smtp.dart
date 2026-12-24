// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GrafanaSmtp({
  /// Whether to enable the smtp setting of the Grafana instance. Defaults to `false`.
  final pulumi.Input<bool?>? enabled,

  /// Address used when sending emails.
  required final pulumi.Input<String> fromAddress,

  /// Name used when sending emails. Defaults to `Azure Managed Grafana Notification`.
  final pulumi.Input<String?>? fromName,

  /// SMTP server hostname with port, e.g. test.email.net:587
  required final pulumi.Input<String> host,

  /// Password of SMTP authentication.
  required final pulumi.Input<String> password,

  /// Whether to use TLS when connecting to SMTP server. Possible values are `OpportunisticStartTLS`, `NoStartTLS`, `MandatoryStartTLS`.
  required final pulumi.Input<String> startTlsPolicy,

  /// User of SMTP authentication.
  required final pulumi.Input<String> user,

  /// Whether verify SSL for SMTP server. Defaults to `false`.
  final pulumi.Input<bool?>? verificationSkipEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'fromAddress': fromAddress,
      'fromName': ?fromName,
      'host': host,
      'password': password,
      'startTlsPolicy': startTlsPolicy,
      'user': user,
      'verificationSkipEnabled': ?verificationSkipEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      fromAddress: pulumi.decodeInput(map['fromAddress'], pulumi.decodeString),
      fromName: pulumi.decodeOptionalInput(
        map['fromName'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      startTlsPolicy: pulumi.decodeInput(
        map['startTlsPolicy'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
      verificationSkipEnabled: pulumi.decodeOptionalInput(
        map['verificationSkipEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
