// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudServiceRequiredNetworkTrafficRule({
  /// The direction of required traffic. Possible values are `Inbound`, `Outbound`.
  final pulumi.Input<String?>? direction,

  /// The FQDN list of required traffic.
  final pulumi.Input<List<String>?>? fqdns,

  /// The IP list of required traffic.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// The port of required traffic.
  final pulumi.Input<int?>? port,

  /// The protocol of required traffic.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'fqdns': ?fqdns,
      'ipAddresses': ?ipAddresses,
      'port': ?port,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
