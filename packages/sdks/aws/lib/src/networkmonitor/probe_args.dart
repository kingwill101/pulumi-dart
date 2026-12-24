// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmonitor_probe_probe_args_doc}
/// The set of arguments for Probe.
/// {@endtemplate}
/// {@macro pulumi_networkmonitor_probe_probe_args_doc}
class const ProbeArgs({
  /// Destination IP address. This must be either IPV4 or IPV6.
  required final pulumi.Input<String> destination,

  /// Port associated with the destination. This is required only if the protocol is TCP and must be a number between 1 and 65536.
  final pulumi.Input<int?>? destinationPort,

  /// Name of the monitor.
  required final pulumi.Input<String> monitorName,

  /// Size of the packets sent between the source and destination. This must be a number between 56 and 8500.
  final pulumi.Input<int?>? packetSize,

  /// Protocol used for the network traffic between the source and destination. This must be either TCP or ICMP.
  required final pulumi.Input<String> protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the subnet.
  required final pulumi.Input<String> sourceArn,

  /// Key-value tags for the monitor. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': destination,
      'destinationPort': ?destinationPort,
      'monitorName': monitorName,
      'packetSize': ?packetSize,
      'protocol': protocol,
      'region': ?region,
      'sourceArn': sourceArn,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeInput(map['destination'], pulumi.decodeString),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      packetSize: pulumi.decodeOptionalInput(
        map['packetSize'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceArn: pulumi.decodeInput(map['sourceArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
