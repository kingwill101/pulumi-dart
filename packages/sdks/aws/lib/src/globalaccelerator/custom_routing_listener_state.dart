// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_routing_listener_port_range.dart';

/// Input properties used for looking up and filtering CustomRoutingListener resources.
class const CustomRoutingListenerState({
  /// ARN of a custom routing accelerator.
  final pulumi.Input<String?>? acceleratorArn,

  /// ARN of the custom routing listener.
  final pulumi.Input<String?>? arn,

  /// Port ranges for the connections from clients to the accelerator. See `portRange` below.
  final pulumi.Input<List<CustomRoutingListenerPortRange>?>? portRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorArn': ?acceleratorArn,
      'arn': ?arn,
      'portRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomRoutingListenerPortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  CustomRoutingListenerPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorArn: pulumi.decodeOptionalInput(
        map['acceleratorArn'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRoutingListenerPortRange.fromMap,
        ),
      ),
    );
  }
}
