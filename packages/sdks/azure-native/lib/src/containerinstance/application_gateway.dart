// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_address_pool.dart';

/// Application Gateway the CG profile will use to interact with CGs in a backend pool
class const ApplicationGateway({
  /// List of Application Gateway Backend Address Pools.
  final pulumi.Input<List<ApplicationGatewayBackendAddressPool>?>?
  backendAddressPools,

  /// The Application Gateway ARM resource Id.
  final pulumi.Input<String?>? resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendAddressPool>,
            List<Map<String, dynamic>>
          >(
            backendAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendAddressPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resource': ?resource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPools: pulumi.decodeOptionalInput(
        map['backendAddressPools'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendAddressPool.fromMap,
        ),
      ),
      resource: pulumi.decodeOptionalInput(
        map['resource'],
        pulumi.decodeString,
      ),
    );
  }
}
