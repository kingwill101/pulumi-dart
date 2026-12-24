// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_address_response.dart';

/// Describes a network interface.
class const NetworkInterfaceResponse({
  /// The list of IP addresses in this interface.
  final pulumi.Input<List<IpAddressResponse>?>? ipAddresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddressResponse>,
            List<Map<String, dynamic>>
          >(
            ipAddresses,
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
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeObjectList(value, IpAddressResponse.fromMap),
      ),
    );
  }
}
