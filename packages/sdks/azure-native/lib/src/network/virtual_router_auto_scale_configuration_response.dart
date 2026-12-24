// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The VirtualHub Router autoscale configuration.
class const VirtualRouterAutoScaleConfigurationResponse({
  /// The minimum number of scale units for VirtualHub Router.
  final pulumi.Input<int?>? minCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minCapacity': ?minCapacity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minCapacity: pulumi.decodeOptionalInput(
        map['minCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
