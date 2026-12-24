// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VoiceConnectorOriginationRoute({
  /// The FQDN or IP address to contact for origination traffic.
  required final pulumi.Input<String> host,

  /// The designated origination route port. Defaults to `5060`.
  final pulumi.Input<int?>? port,

  /// The priority associated with the host, with 1 being the highest priority. Higher priority hosts are attempted first.
  required final pulumi.Input<int> priority,

  /// The protocol to use for the origination route. Encryption-enabled Amazon Chime Voice Connectors use TCP protocol by default.
  required final pulumi.Input<String> protocol,

  /// The weight associated with the host. If hosts are equal in priority, calls are redistributed among them based on their relative weight.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'port': ?port,
      'priority': priority,
      'protocol': protocol,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
