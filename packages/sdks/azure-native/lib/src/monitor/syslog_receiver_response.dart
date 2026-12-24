// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Base receiver using TCP as transport protocol.
class SyslogReceiverResponse {
  /// Syslog receiver endpoint definition. Example: 0.0.0.0:&lt;port&gt;.
  final pulumi.Input<String> endpoint;

  /// Protocol to parse syslog messages. Default rfc3164
  final pulumi.Input<String?>? protocol;

  /// Creates a new [SyslogReceiverResponse].
  /// [endpoint] Syslog receiver endpoint definition. Example: 0.0.0.0:&lt;port&gt;.
  /// [protocol] Protocol to parse syslog messages. Default rfc3164
  new({required this.endpoint, pulumi.Input<String?>? protocol})
    : protocol = protocol ?? pulumi.Input.fromValue('rfc3164');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endpoint': endpoint, 'protocol': ?protocol};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
