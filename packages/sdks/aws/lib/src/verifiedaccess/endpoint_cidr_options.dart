// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_cidr_options_port_range.dart';

class const EndpointCidrOptions({
  /// CIDR block to send traffic to.
  required final pulumi.Input<String> cidr,

  /// Port ranges. See below.
  required final pulumi.Input<List<EndpointCidrOptionsPortRange>> portRanges,

  /// Protocol. Currently `tcp` is supported.
  final pulumi.Input<String?>? protocol,

  /// IDs of the subnets.
  final pulumi.Input<List<String>?>? subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': cidr,
      'portRanges':
          pulumi.Input.mapInputValue<
            List<EndpointCidrOptionsPortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointCidrOptionsPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': ?protocol,
      'subnetIds': ?subnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      portRanges: pulumi.decodeInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointCidrOptionsPortRange.fromMap,
        ),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
