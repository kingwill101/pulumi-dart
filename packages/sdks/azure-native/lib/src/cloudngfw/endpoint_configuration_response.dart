// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress_response.dart';

/// Endpoint Configuration for frontend and backend
class const EndpointConfigurationResponse({
  /// Address Space
  required final pulumi.Input<IPAddressResponse> address,

  /// port ID
  required final pulumi.Input<String> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address':
          pulumi.Input.mapInputValue<IPAddressResponse, Map<String, dynamic>>(
            address,
            (value) => value.toMap(),
          ),
      'port': port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeObjectInput(
        map['address'],
        IPAddressResponse.fromMap,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
    );
  }
}
