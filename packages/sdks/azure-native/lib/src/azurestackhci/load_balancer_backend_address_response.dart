// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_backend_address_properties_response.dart';

/// LoadBalancer Backend Address
class const LoadBalancerBackendAddressResponse({
  /// name of the backend address
  required final pulumi.Input<String> name,

  /// backend address properties
  required final pulumi.Input<LoadBalancerBackendAddressPropertiesResponse>
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            LoadBalancerBackendAddressPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        LoadBalancerBackendAddressPropertiesResponse.fromMap,
      ),
    );
  }
}
