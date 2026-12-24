// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fargate_service_capacity.dart';
import 'service_capacity_provider.dart';

class const ServiceCapacity({
  /// Select Fargate, overriding the cluster default.
  ///
  /// Default - Not explicitly selected.
  final pulumi.Input<FargateServiceCapacity?>? fargate,

  /// Select a nonempty list of existing Managed Instances or EC2 providers. Each must belong to this
  /// service's cluster. Duplicate providers are rejected. List order has no priority semantics.
  ///
  /// Default - Not explicitly selected.
  final pulumi.Input<List<ServiceCapacityProvider>?>? providers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fargate':
          ?pulumi.Input.mapOptionalInputValue<
            FargateServiceCapacity,
            Map<String, dynamic>
          >(fargate, (value) => value.toMap()),
      'providers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceCapacityProvider>,
            List<Map<String, dynamic>>
          >(
            providers,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceCapacityProvider,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fargate: pulumi.decodeOptionalObjectInput(
        map['fargate'],
        FargateServiceCapacity.fromMap,
      ),
      providers: pulumi.decodeOptionalInput(
        map['providers'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceCapacityProvider.fromMap),
      ),
    );
  }
}
