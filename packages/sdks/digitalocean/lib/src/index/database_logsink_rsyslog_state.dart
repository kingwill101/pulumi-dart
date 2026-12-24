// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DatabaseLogsinkRsyslog resources.
class const DatabaseLogsinkRsyslogState({
  /// CA certificate for TLS verification in PEM format. Can be specified using `file()` function.
  final pulumi.Input<String?>? caCert,

  /// Client certificate for mutual TLS authentication in PEM format. **Note**: Requires `tls` to be `true`.
  final pulumi.Input<String?>? clientCert,

  /// Client private key for mutual TLS authentication in PEM format. **Note**: Requires `tls` to be `true`. This field is marked as sensitive and is stored in the Terraform state. Conflicts with `clientKeyWo`.
  final pulumi.Input<String?>? clientKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Client private key for mutual TLS authentication in PEM format, as a write-only argument. It is never stored in the Terraform state. It is still recorded in plan files as part of the configuration snapshot, so treat plan files as sensitive. Requires Terraform 1.11 or later and must be used with `clientKeyWoVersion`. Conflicts with `clientKey`.
  final pulumi.Input<String?>? clientKeyWo,

  /// An integer version of `clientKeyWo`. Terraform cannot detect changes to write-only values, so change this value to update the key.
  final pulumi.Input<int?>? clientKeyWoVersion,

  /// UUID of the source database cluster that will forward logs.
  final pulumi.Input<String?>? clusterId,

  /// Log format to use. Must be one of `rfc5424` (default), `rfc3164`, or `custom`.
  final pulumi.Input<String?>? format,

  /// Custom logline template. **Required** when `format` is set to `custom`. Supports rsyslog-style templating with the following tokens: `%HOSTNAME%`, `%app-name%`, `%msg%`, `%msgid%`, `%pri%`, `%procid%`, `%structured-data%`, `%timestamp%`, and `%timestamp:::date-rfc3339%`.
  final pulumi.Input<String?>? logline,

  /// The unique identifier for the logsink as returned by the DigitalOcean API.
  final pulumi.Input<String?>? logsinkId,

  /// Display name for the logsink. **Note**: This is immutable; changing it will force recreation of the resource.
  final pulumi.Input<String?>? name,

  /// Port number for the rsyslog server. Must be between 1 and 65535.
  final pulumi.Input<int?>? port,

  /// Hostname or IP address of the rsyslog server.
  final pulumi.Input<String?>? server,

  /// Content of the structured data block for RFC5424 messages.
  final pulumi.Input<String?>? structuredData,

  /// Enable TLS encryption for the rsyslog connection. Defaults to `false`. **Note**: It is highly recommended to enable TLS as log messages may contain sensitive information.
  final pulumi.Input<bool?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caCert': ?caCert,
      'clientCert': ?clientCert,
      'clientKey': ?clientKey,
      'clientKeyWo': ?clientKeyWo,
      'clientKeyWoVersion': ?clientKeyWoVersion,
      'clusterId': ?clusterId,
      'format': ?format,
      'logline': ?logline,
      'logsinkId': ?logsinkId,
      'name': ?name,
      'port': ?port,
      'server': ?server,
      'structuredData': ?structuredData,
      'tls': ?tls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caCert: pulumi.decodeOptionalInput(map['caCert'], pulumi.decodeString),
      clientCert: pulumi.decodeOptionalInput(
        map['clientCert'],
        pulumi.decodeString,
      ),
      clientKey: pulumi.decodeOptionalInput(
        map['clientKey'],
        pulumi.decodeString,
      ),
      clientKeyWo: pulumi.decodeOptionalInput(
        map['clientKeyWo'],
        pulumi.decodeString,
      ),
      clientKeyWoVersion: pulumi.decodeOptionalInput(
        map['clientKeyWoVersion'],
        pulumi.decodeInt,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      logline: pulumi.decodeOptionalInput(map['logline'], pulumi.decodeString),
      logsinkId: pulumi.decodeOptionalInput(
        map['logsinkId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
      structuredData: pulumi.decodeOptionalInput(
        map['structuredData'],
        pulumi.decodeString,
      ),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeBool),
    );
  }
}
