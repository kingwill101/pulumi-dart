// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_backend_address_properties.dart';

/// LoadBalancer Backend Address
class const LoadBalancerBackendAddress({
  /// name of the backend address
  required final pulumi.Input<String> name,

  /// backend address properties
  required final pulumi.Input<LoadBalancerBackendAddressProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            LoadBalancerBackendAddressProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        LoadBalancerBackendAddressProperties.fromMap,
      ),
    );
  }
}
