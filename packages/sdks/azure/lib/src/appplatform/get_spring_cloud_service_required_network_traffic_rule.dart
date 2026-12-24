// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSpringCloudServiceRequiredNetworkTrafficRule({
  /// The direction of required traffic. Possible values are `Inbound`, `Outbound`.
  required final pulumi.Input<String> direction,

  /// The FQDN list of required traffic.
  required final pulumi.Input<List<String>> fqdns,

  /// The IP list of required traffic.
  required final pulumi.Input<List<String>> ipAddresses,

  /// The port of required traffic.
  required final pulumi.Input<int> port,

  /// The protocol of required traffic.
  required final pulumi.Input<String> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'fqdns': fqdns,
      'ipAddresses': ipAddresses,
      'port': port,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      fqdns: pulumi.decodeInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddresses: pulumi.decodeInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
    );
  }
}
