// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceEndpoint resource properties.
class const ServiceEndpointResourceResponseProperties({
  /// The paired location that will be used by this ServiceEndpoint.
  required final pulumi.Input<String> pairedLocation,

  /// ServiceEndpoint pre-allocated capacity controls the maximum requests-per-second allowed for that endpoint. Only applicable when Account configuration is Capacity.
  final pulumi.Input<int?>? preAllocatedCapacity,

  /// The resource provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// The URL where the ServiceEndpoint API is accessible at.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pairedLocation': pairedLocation,
      'preAllocatedCapacity': ?preAllocatedCapacity,
      'provisioningState': provisioningState,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pairedLocation: pulumi.decodeInput(
        map['pairedLocation'],
        pulumi.decodeString,
      ),
      preAllocatedCapacity: pulumi.decodeOptionalInput(
        map['preAllocatedCapacity'],
        pulumi.decodeInt,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
