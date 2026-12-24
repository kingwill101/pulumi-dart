// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_gateway_auto_scale_bounds.dart';

/// Virtual Network Gateway Autoscale Configuration details
class const VirtualNetworkGatewayAutoScaleConfiguration({
  /// The bounds of the autoscale configuration
  final pulumi.Input<VirtualNetworkGatewayAutoScaleBounds?>? bounds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bounds':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayAutoScaleBounds,
            Map<String, dynamic>
          >(bounds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bounds: pulumi.decodeOptionalObjectInput(
        map['bounds'],
        VirtualNetworkGatewayAutoScaleBounds.fromMap,
      ),
    );
  }
}
