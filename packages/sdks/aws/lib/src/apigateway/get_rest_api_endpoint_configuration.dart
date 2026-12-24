// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRestApiEndpointConfiguration({
  /// IP address types that can invoke a REST API.
  required final pulumi.Input<String> ipAddressType,

  /// List of endpoint types.
  required final pulumi.Input<List<String>> types,

  /// Set of VPC Endpoint identifiers.
  required final pulumi.Input<List<String>> vpcEndpointIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressType': ipAddressType,
      'types': types,
      'vpcEndpointIds': vpcEndpointIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressType: pulumi.decodeInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      types: pulumi.decodeInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcEndpointIds: pulumi.decodeInput(
        map['vpcEndpointIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
