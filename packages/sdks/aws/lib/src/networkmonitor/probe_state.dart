// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Probe resources.
class const ProbeState({
  /// Address family of the probe. Valid values are `IPV4` and `IPV6`.
  final pulumi.Input<String?>? addressFamily,

  /// ARN of the attachment.
  final pulumi.Input<String?>? arn,

  /// Destination IP address. This must be either IPV4 or IPV6.
  final pulumi.Input<String?>? destination,

  /// Port associated with the destination. This is required only if the protocol is TCP and must be a number between 1 and 65536.
  final pulumi.Input<int?>? destinationPort,

  /// Name of the monitor.
  final pulumi.Input<String?>? monitorName,

  /// Size of the packets sent between the source and destination. This must be a number between 56 and 8500.
  final pulumi.Input<int?>? packetSize,

  /// ID of the probe.
  final pulumi.Input<String?>? probeId,

  /// Protocol used for the network traffic between the source and destination. This must be either TCP or ICMP.
  final pulumi.Input<String?>? protocol,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the subnet.
  final pulumi.Input<String?>? sourceArn,

  /// Key-value tags for the monitor. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the VPC associated with the probe's subnet.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': ?addressFamily,
      'arn': ?arn,
      'destination': ?destination,
      'destinationPort': ?destinationPort,
      'monitorName': ?monitorName,
      'packetSize': ?packetSize,
      'probeId': ?probeId,
      'protocol': ?protocol,
      'region': ?region,
      'sourceArn': ?sourceArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeOptionalInput(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      monitorName: pulumi.decodeOptionalInput(
        map['monitorName'],
        pulumi.decodeString,
      ),
      packetSize: pulumi.decodeOptionalInput(
        map['packetSize'],
        pulumi.decodeInt,
      ),
      probeId: pulumi.decodeOptionalInput(map['probeId'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceArn: pulumi.decodeOptionalInput(
        map['sourceArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
