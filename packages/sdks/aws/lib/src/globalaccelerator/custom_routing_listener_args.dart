// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_routing_listener_port_range.dart';

/// {@template pulumi_globalaccelerator_custom_routing_listener_custom_routing_listener_args_doc}
/// The set of arguments for CustomRoutingListener.
/// {@endtemplate}
/// {@macro pulumi_globalaccelerator_custom_routing_listener_custom_routing_listener_args_doc}
class const CustomRoutingListenerArgs({
  /// ARN of a custom routing accelerator.
  required final pulumi.Input<String> acceleratorArn,

  /// Port ranges for the connections from clients to the accelerator. See `portRange` below.
  required final pulumi.Input<List<CustomRoutingListenerPortRange>> portRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorArn': acceleratorArn,
      'portRanges':
          pulumi.Input.mapInputValue<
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
      acceleratorArn: pulumi.decodeInput(
        map['acceleratorArn'],
        pulumi.decodeString,
      ),
      portRanges: pulumi.decodeInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomRoutingListenerPortRange.fromMap,
        ),
      ),
    );
  }
}
