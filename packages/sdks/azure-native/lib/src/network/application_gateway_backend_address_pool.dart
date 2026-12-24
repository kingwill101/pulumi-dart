// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_backend_address.dart';

/// Backend Address Pool of an application gateway.
class const ApplicationGatewayBackendAddressPool({
  /// Backend addresses.
  final pulumi.Input<List<ApplicationGatewayBackendAddress>?>? backendAddresses,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the backend address pool that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayBackendAddress>,
            List<Map<String, dynamic>>
          >(
            backendAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayBackendAddress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddresses: pulumi.decodeOptionalInput(
        map['backendAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayBackendAddress.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
