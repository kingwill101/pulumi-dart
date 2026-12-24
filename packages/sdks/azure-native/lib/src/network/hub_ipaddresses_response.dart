// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_public_ipaddresses_response.dart';

/// IP addresses associated with azure firewall.
class const HubIPAddressesResponse({
  /// Private IP Address associated with azure firewall.
  final pulumi.Input<String?>? privateIPAddress,

  /// Public IP addresses associated with azure firewall.
  final pulumi.Input<HubPublicIPAddressesResponse?>? publicIPs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIPAddress': ?privateIPAddress,
      'publicIPs':
          ?pulumi.Input.mapOptionalInputValue<
            HubPublicIPAddressesResponse,
            Map<String, dynamic>
          >(publicIPs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      publicIPs: pulumi.decodeOptionalObjectInput(
        map['publicIPs'],
        HubPublicIPAddressesResponse.fromMap,
      ),
    );
  }
}
