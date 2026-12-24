// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_address_pool_properties.dart';

/// Backend address pool for the load balancer.
class const BackendAddressPool({
  /// name of the backend pool.
  required final pulumi.Input<String> name,

  /// properties for the backend pool
  required final pulumi.Input<BackendAddressPoolProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            BackendAddressPoolProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        BackendAddressPoolProperties.fromMap,
      ),
    );
  }
}
