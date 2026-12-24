// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceEndpoint resource properties.
class const ServiceEndpointResourceProperties({
  /// ServiceEndpoint pre-allocated capacity controls the maximum requests-per-second allowed for that endpoint. Only applicable when Account configuration is Capacity.
  final pulumi.Input<int?>? preAllocatedCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'preAllocatedCapacity': ?preAllocatedCapacity};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preAllocatedCapacity: pulumi.decodeOptionalInput(
        map['preAllocatedCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
