// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_address_response.dart';

/// The flow endpoints configuration.
class const FlowEndpointsResponse({
  /// The access endpoint ip address.
  final pulumi.Input<List<IpAddressResponse>?>? accessEndpointIpAddresses,

  /// The outgoing ip address.
  final pulumi.Input<List<IpAddressResponse>?>? outgoingIpAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpointIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddressResponse>,
            List<Map<String, dynamic>>
          >(
            accessEndpointIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  IpAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outgoingIpAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddressResponse>,
            List<Map<String, dynamic>>
          >(
            outgoingIpAddresses,
            (value) =>
                pulumi.Input.encodeList<
                  IpAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpointIpAddresses: pulumi.decodeOptionalInput(
        map['accessEndpointIpAddresses'],
        (value) => pulumi.decodeObjectList(value, IpAddressResponse.fromMap),
      ),
      outgoingIpAddresses: pulumi.decodeOptionalInput(
        map['outgoingIpAddresses'],
        (value) => pulumi.decodeObjectList(value, IpAddressResponse.fromMap),
      ),
    );
  }
}
