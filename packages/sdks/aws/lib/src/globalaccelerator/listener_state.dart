// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_port_range.dart';

/// Input properties used for looking up and filtering Listener resources.
class const ListenerState({
  /// ARN of your accelerator.
  final pulumi.Input<String?>? acceleratorArn,

  /// ARN of the listener.
  final pulumi.Input<String?>? arn,

  /// Direct all requests from a user to the same endpoint. Valid values are `NONE`, `SOURCE_IP`. Default: `NONE`. If `NONE`, Global Accelerator uses the "five-tuple" properties of source IP address, source port, destination IP address, destination port, and protocol to select the hash value. If `SOURCE_IP`, Global Accelerator uses the "two-tuple" properties of source (client) IP address and destination IP address to select the hash value.
  final pulumi.Input<String?>? clientAffinity,

  /// Port ranges for the connections from clients to the accelerator. See `portRange` below.
  final pulumi.Input<List<ListenerPortRange>?>? portRanges,

  /// Protocol for the connections from clients to the accelerator. Valid values are `TCP`, `UDP`.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorArn': ?acceleratorArn,
      'arn': ?arn,
      'clientAffinity': ?clientAffinity,
      'portRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListenerPortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  ListenerPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorArn: pulumi.decodeOptionalInput(
        map['acceleratorArn'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clientAffinity: pulumi.decodeOptionalInput(
        map['clientAffinity'],
        pulumi.decodeString,
      ),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(value, ListenerPortRange.fromMap),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
